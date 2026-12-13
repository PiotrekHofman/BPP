"""Wypisuje pełną gramatykę przykładu z parą początkową S,J na stdout."""

from dataclasses import dataclass
from itertools import count


@dataclass(frozen=True)
class Edge:
    src: str
    op: str
    register: str
    dst: str
    color: str = ""


def reset_machine():
    edges = []
    fresh = count()

    def path(src, operations, dst):
        for i, (op, register) in enumerate(operations):
            target = dst if i + 1 == len(operations) else f"aux_{next(fresh)}"
            edges.append(Edge(src, op, register, target))
            src = target

    def jump(src, dst, color=""):
        edges.append(Edge(src, "nop", "", dst, color))

    jump("in", "boundary")
    jump("boundary", "distribute")
    path("distribute", [("dec", "Y"), ("inc", "fuel"), ("inc", "cu"),
                        ("inc", "cv")], "distribute")
    path("distribute", [("reset", "Y")], "r0")

    # Program: na przemian dodaj jednostkę i przenieś wszystko na drugi licznik.
    # Kolorem jest aktualny stan po wykonaniu zadanej liczby instrukcji.
    program = {
        "r0": ("inc", "u", "r1"), "r1": ("test", "u", "b0", "r2"),
        "r2": ("inc", "v", "r1"),
        "b0": ("inc", "v", "b1"), "b1": ("test", "v", "r0", "b2"),
        "b2": ("inc", "u", "b1"),
    }
    for pc, (instruction, reg, *targets) in program.items():
        path(pc, [("reset", "fuel")], f"group_{pc[0]}")
        charged = f"charged_{pc}"
        path(pc, [("dec", "fuel"), ("inc", "used")], charged)
        if instruction == "inc":
            path(charged, [("dec", f"c{reg}"), ("inc", reg)], targets[0])
        else:
            path(charged, [("reset", reg)], targets[0])
            path(charged, [("dec", reg), ("inc", f"c{reg}")], targets[1])

    for color in ("r", "b"):
        group = f"group_{color}"
        a, b, c = (f"group_{color}_{i}" for i in range(3))
        path(group, [("dec", "used")], a)
        for src, dst, reg in ((a, b, "u"), (b, c, "v")):
            for choice in (reg, f"c{reg}"):
                path(src, [("dec", choice)], dst)
        path(c, [("inc", "Y")], group)
        cleanup = [("reset", x) for x in ("fuel", "used", "u", "cu", "v", "cv")]
        path(group, cleanup + [("inc", "Y")], f"last_{color}")
        jump(f"last_{color}", "boundary", color)

    # Odczyt końcowy jest jednokierunkowy. X nie jest zmienną głównego cyklu.
    path("boundary", [("reset", "X")], "readout")
    path("readout", [("dec", "Y"), ("inc", "X")], "readout")
    jump("readout", "out")
    return edges


def grammar():
    edges = reset_machine()
    controls = {"final"} | {"q_" + pc for e in edges for pc in (e.src, e.dst)}
    regs = {e.register for e in edges if e.register}
    phases = {i: (f"phase_{i}", f"ticket_{i}")
              for i, e in enumerate(edges) if e.op == "inc"}
    controls.update(phase for phase, _ in phases.values())
    tickets = {ticket for _, ticket in phases.values()}
    upper = controls | regs | tickets | {"hit"}
    core = []

    def rule(src, label, *rhs):
        core.append((src, label, tuple(rhs)))

    def row(src, label, rhs, guards):
        rule(src, label, *rhs)
        for guard in sorted(guards):
            rule(guard, label, guard, *rhs)

    for token in sorted(upper):
        rule(token, "tau", "A")
        rule(token, f"read.{token}", "A")
    rule("A", "tau")
    for i, e in enumerate(edges):
        src, dst = "q_" + e.dst, "q_" + e.src
        guards = controls - {src}
        if e.op == "nop":
            if e.color:
                guards |= (regs - {"Y"}) | tickets
            row(src, f"color.{e.color}" if e.color else f"jump.{i}", (dst,), guards)
        elif e.op == "dec":
            row(src, f"add.{i}", (dst, e.register), guards)
        elif e.op == "reset":
            row(src, f"zero.{i}", (dst,), guards | {e.register})
        elif e.op == "inc":
            phase, ticket = phases[i]
            row(src, f"enter.{i}", (phase,), guards)
            row(e.register, f"use.{i}", (ticket,), (controls - {phase}) | {ticket})
            row(phase, f"exit.{i}", (dst,), controls - {phase})
            row(ticket, f"clean.{i}", (), {phase})
        else:
            raise ValueError(e.op)
    row("q_in", "finish", ("final",), controls - {"q_in"})
    row("A", "h", ("hit",), upper - {"final"})

    rules = [(src, label, rhs + (("buf",) if src == "X" else ()))
             for src, label, rhs in core]
    rules.extend((ctrl, "c", (ctrl, "X", "A")) for ctrl in sorted(controls))
    rules.extend([
        ("S", "tau", ("J",)), ("S", "a", ("F",)),
        ("J", "tau", ("J", "D")), ("J", "a", ("R",)),
        ("F", "c", ("F", "X")), ("R", "c", ("F", "X")), ("D", "c", ("X",)),
        ("F", "b", ("M", "A", "q_out")), ("F", "b", ("M", "q_out")),
        ("R", "b", ("M", "q_out")), ("D", "b", ("M", "A", "q_out")),
        ("buf", "b", ("M", "A", "q_out")),
        ("M", "c", ("M", "X")), ("M", "b", ("M", "A", "q_out")),
        ("M", "b", ("M", "q_out")),
    ])
    return rules


if __name__ == "__main__":
    print("# BPP | initial pair: S, J | silent label: tau | empty multiset: 0")
    for source, label, target in grammar():
        print(f"{source} --{label}--> {' '.join(target) or '0'}")
