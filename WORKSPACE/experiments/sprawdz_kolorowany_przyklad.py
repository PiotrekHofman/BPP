"""Niezależna kontrola tabeli BPP i pełny BFS jednego cyklu dla małych zapasów.

Uruchomienie nie przycina liczników. Główny cykl zamykamy na pierwszym
powrocie do boundary. Gałąź odczytu ma osobny test i nigdy nie wraca do cyklu.
"""

from collections import Counter, defaultdict, deque
from pathlib import Path
from time import perf_counter

from gramatyka_bez_strategii_pa import reset_machine


GRAMMAR = Path(__file__).resolve().parents[2] / "EXAMPLES" / "Brak presburgerowskiej strategii Spoilera.bpp"
REGISTERS = ("Y", "X", "fuel", "used", "u", "cu", "v", "cv")


def read_grammar():
    rules = Counter()
    for line in GRAMMAR.read_text().splitlines():
        if not line or line.startswith("#"):
            continue
        prefix, rhs = line.split("-->")
        src, label = prefix.split(" --")
        tokens = () if rhs.strip() == "0" else tuple(sorted(rhs.split()))
        rules[(src, label, tokens)] += 1
    return rules


def check_translation(edges):
    """Odtwórz multizbiór reguł z równania poprzednika i pełnej listy strażników."""
    expected = Counter()
    vertices = {pc for e in edges for pc in (e.src, e.dst)}
    addition_edges = [i for i, e in enumerate(edges) if e.op == "inc"]
    control = {"final"} | {"q_" + pc for pc in vertices} | {f"phase_{i}" for i in addition_edges}
    tickets = {f"ticket_{i}" for i in addition_edges}
    registers = set(REGISTERS)
    assert registers == {e.register for e in edges if e.op != "nop"}
    upper = control | tickets | registers | {"hit"}

    def add(src, label, *rhs):
        expected[(src, label, tuple(sorted(rhs)))] += 1

    def core(src, label, *rhs):
        if src == "X":
            rhs += ("buf",)
        add(src, label, *rhs)

    def guarded(label, src, rhs, guards):
        core(src, label, *rhs)
        for token in guards:
            core(token, label, token, *rhs)

    for token in upper:
        core(token, "tau", "A")
        core(token, "read." + token, "A")
    core("A", "tau")
    guarded("h", "A", ("hit",), upper - {"final"})
    guarded("finish", "q_in", ("final",), control - {"q_in"})
    assert [(e.src, e.dst, e.color) for e in edges if e.color] == [
        ("last_r", "boundary", "r"), ("last_b", "boundary", "b")
    ]
    for i, edge in enumerate(edges):
        source, target = "q_" + edge.dst, "q_" + edge.src
        other_controls = control - {source}
        if edge.op == "nop":
            if edge.color:
                guarded("color." + edge.color, source, (target,),
                        other_controls | tickets | (registers - {"Y"}))
            else:
                guarded(f"jump.{i}", source, (target,), other_controls)
        elif edge.op == "reset":
            guarded(f"zero.{i}", source, (target,), other_controls | {edge.register})
        elif edge.op == "dec":
            guarded(f"add.{i}", source, (target, edge.register), other_controls)
        elif edge.op == "inc":
            phase, ticket = f"phase_{i}", f"ticket_{i}"
            guarded(f"enter.{i}", source, (phase,), other_controls)
            guarded(f"use.{i}", edge.register, (ticket,), (control - {phase}) | {ticket})
            guarded(f"exit.{i}", phase, (target,), control - {phase})
            guarded(f"clean.{i}", ticket, (), {phase})
        else:
            raise AssertionError(edge)

    for token in control:
        add(token, "c", token, "A", "X")
    wrapper = {
        "S": [("tau", ("J",)), ("a", ("F",))],
        "J": [("tau", ("J", "D")), ("a", ("R",))],
        "F": [("c", ("F", "X")), ("b", ("M", "q_out")), ("b", ("M", "q_out", "A"))],
        "R": [("c", ("F", "X")), ("b", ("M", "q_out"))],
        "D": [("c", ("X",)), ("b", ("M", "q_out", "A"))],
        "buf": [("b", ("M", "q_out", "A"))],
        "M": [("c", ("M", "X")), ("b", ("M", "q_out")), ("b", ("M", "q_out", "A"))],
    }
    for token, moves in wrapper.items():
        for label, rhs in moves:
            add(token, label, *rhs)
    literal = read_grammar()
    assert expected == literal, (expected - literal, literal - expected)
    return sum(literal.values()), len(edges)


def apply(edge, values):
    if edge.op == "nop":
        return values
    index = REGISTERS.index(edge.register)
    value = values[index]
    if edge.op == "dec" and value == 0:
        return None
    if edge.op == "reset":
        new = 0
    elif edge.op == "inc":
        new = value + 1
    else:
        assert edge.op == "dec"
        new = value - 1
    return values[:index] + (new,) + values[index + 1:]


def explore(outgoing, m, extraction):
    initial = ("boundary", (m, 0, 0, 0, 0, 0, 0, 0))
    queue, seen = deque([initial]), {initial}
    ends = set()
    maximum_queue = 1
    while queue:
        pc, values = queue.popleft()
        for edge in outgoing[pc]:
            if pc == "boundary" and (edge.dst == "readout") != extraction:
                continue
            result = apply(edge, values)
            if result is None:
                continue
            if edge.color:
                assert not extraction and edge.dst == "boundary" and all(v == 0 for v in result[1:])
                ends.add((edge.color, result[0]))
                continue
            if edge.dst == "out":
                assert extraction and all(v == 0 for v in result[2:])
                assert result[0] + result[1] == m
                ends.add(result[1])
                continue
            state = (edge.dst, result)
            if state not in seen:
                seen.add(state)
                queue.append(state)
        maximum_queue = max(maximum_queue, len(queue))
    return ends, len(seen), maximum_queue


def expected_color(m):
    # Długości kolejnych monochromatycznych bloków programu wynoszą 4,6,8,...
    length = 4
    red = True
    while m >= length:
        m -= length
        length += 2
        red = not red
    return "r" if red else "b"


def run():
    edges = reset_machine()
    print("reguły BPP, krawędzie maszyny:", check_translation(edges))
    outgoing = defaultdict(list)
    for edge in edges:
        outgoing[edge.src].append(edge)
    print("m  maksimum  kolor  odwiedzone  kolejka_max  czas_s  stany_odczytu")
    for m in range(9):
        start = perf_counter()
        ends, states, maximum_queue = explore(outgoing, m, extraction=False)
        max_y = max(y for _, y in ends)
        colors = {color for color, y in ends if y == max_y}
        assert max_y == m + 1 and colors == {expected_color(m)}, (m, ends, colors)
        extracted, readout_states, _ = explore(outgoing, m, extraction=True)
        assert extracted == set(range(m + 1))
        print(m, max_y, expected_color(m), states, maximum_queue,
              f"{perf_counter() - start:.4f}", readout_states)


if __name__ == "__main__":
    run()
