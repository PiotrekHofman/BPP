"""Sprawdza skończone aproksymanty S na pełnych regułach redukcji z RCM."""

from collections import defaultdict
from functools import cache


def compile_machine(q_in, q_out, instructions, demand=()):
    states = sorted({q_in, q_out} | {q for i, _, _, j in instructions for q in (i, j)})
    counters = sorted({x for _, _, x, _ in instructions} | set(demand))
    locations = {"Q" + q for q in states} | {"F"}
    phases = {i: (f"R{i}", f"T{i}") for i, row in enumerate(instructions)
              if row[1] == "inc"}
    locations.update(r for r, _ in phases.values())
    upper = sorted(locations | set(counters) | {t for _, t in phases.values()} | {"P"})
    types = ["A"] + upper
    type_id = {h: i for i, h in enumerate(types)}
    by_label = defaultdict(list)

    def rule(label, source, output):
        by_label[label].append((type_id[source], tuple(type_id[h] for h in output)))

    def row(label, source, output, guards):
        rule(label, source, output)
        for guard in sorted(guards):
            rule(label, guard, [guard] + output)

    for h in upper:
        rule("tau", h, ["A"])
        rule("b" + h, h, ["A"])
    rule("tau", "A", [])
    for i, (q, op, x, q_next) in enumerate(instructions):
        src, dst = "Q" + q_next, "Q" + q
        if op == "inc":
            phase, ticket = phases[i]
            row(f"enter{i}", src, [phase], locations - {src})
            row(f"use{i}", x, [ticket], (locations - {phase}) | {ticket})
            row(f"exit{i}", phase, [dst], locations - {phase})
            row(f"clean{i}", ticket, [], {phase})
        elif op == "dec":
            row(f"add{i}", src, [dst, x], locations - {src})
        elif op == "reset":
            row(f"test{i}", src, [dst], (locations - {src}) | {x})
        else:
            raise ValueError(op)
    row("finish", "Q" + q_in, ["F"], locations - {"Q" + q_in})
    row("h", "A", ["P"], set(upper) - {"F"})

    def make_state(tokens):
        counts = [0] * len(types)
        for h in tokens:
            counts[type_id[h]] += 1
        return tuple(counts)

    common = ["Q" + q_out, *demand]
    return by_label, (make_state(["A", *common]), make_state(common))


def horizons(q_in, q_out, instructions, limit=None, witness=None, demand=()):
    by_label, start = compile_machine(q_in, q_out, instructions, demand)

    @cache
    def strong(state, label):
        result = set()
        for source, output in by_label[label]:
            if state[source]:
                nxt = list(state)
                nxt[source] -= 1
                for i in output:
                    nxt[i] += 1
                result.add(tuple(nxt))
        return result

    @cache
    def silent(state):
        todo, visited = [state], {state}
        while todo:
            new = strong(todo.pop(), "tau") - visited
            visited.update(new)
            todo.extend(new)
        return visited

    @cache
    def weak(state, label):
        if label == "tau":
            return silent(state)
        return {v for u in silent(state) for w in strong(u, label) for v in silent(w)}

    def survives(p, q, k):
        if p == q or k == 0:
            return True
        # Krotka kolejnych silnych odczytów prywatnych obala nierówną
        # liczność w min(p_H,q_H)+1 rundach, niezależnie od innych ruchów.
        if any(a != b and min(a, b) < k for a, b in zip(p[1:], q[1:])):
            return False
        return ordered(p, q, k) if p < q else ordered(q, p, k)

    @cache
    def ordered(p, q, k):
        for src, defender in ((p, q), (q, p)):
            for label in by_label:
                for attacked in strong(src, label):
                    replies = weak(defender, label)
                    if attacked in replies:
                        continue
                    nearest = sorted(replies, key=lambda reply: (
                        attacked[1:] != reply[1:],
                        sum(abs(a - b) for a, b in zip(attacked, reply))))
                    if not any(survives(attacked, reply, k - 1) for reply in nearest):
                        return False
        return True

    @cache
    def strategy_depth(p, q, index):
        source, defender = p, q
        private = next((name for name, rules in by_label.items() if name.startswith("b")
                        and p[rules[0][0]] != q[rules[0][0]]), None)
        if private is not None:
            label = private
            i = by_label[label][0][0]
            if p[i] < q[i]:
                source, defender = q, p
            next_index = index
        else:
            label = witness[index]
            next_index = index + 1
        targets = strong(source, label)
        assert len(targets) == 1, (source, label, targets)
        target, = targets
        return 1 + max((strategy_depth(target, reply, next_index)
                        for reply in weak(defender, label)), default=0)

    if witness is not None:
        return strategy_depth(*start, 0)

    for depth in range(1, limit + 1):
        if not survives(*start, depth):
            return depth
    return None


if __name__ == "__main__":
    examples = [
        ("pusty przebieg", "0", "0", [], 4, True),
        ("brak przejść", "0", "1", [], 5, False),
        ("zwiększenie z zera", "0", "1", [("0", "inc", "X", "1")], 6, True),
        ("zmniejszenie z zera", "0", "1", [("0", "dec", "X", "1")], 5, False),
        ("reset z zera", "0", "1", [("0", "reset", "X", "1")], 5, True),
        ("reset i zmniejszenie", "0", "2",
         [("0", "reset", "X", "1"), ("1", "dec", "X", "2")], 5, False),
    ]
    for name, q_in, q_out, instructions, bound, reachable in examples:
        depth = horizons(q_in, q_out, instructions, bound)
        print(f"{name}: pierwsze odróżnienie {depth}" if depth is not None
              else f"{name}: para należy do R_S({bound})", flush=True)
        assert (depth is not None) == reachable
    depth = horizons("0", "2", [("0", "inc", "X", "1"), ("1", "dec", "X", "2")],
                     witness=("add1", "enter0", "use0", "exit0", "clean0", "finish", "h"))
    print(f"zwiększenie i zmniejszenie: górna granica ze strategii {depth}")
    assert depth == 8
    increment = [("0", "inc", "X", "1")]
    depth = horizons("0", "1", increment, demand=("X",),
                     witness=("enter0", "use0", "exit0", "clean0", "finish", "h"))
    assert depth == 7
    print(f"zwiększenie i cel 1X: górna granica ze strategii {depth}")
    assert horizons("0", "1", increment, limit=4, demand=("X", "X")) is None
    print("zwiększenie i cel 2X: para należy do R_S(4)")
