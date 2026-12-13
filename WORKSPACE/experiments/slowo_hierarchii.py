"""Sprawdzenie śladu w G1 na pełnych zbiorach osiągalnych stanów."""

from itertools import chain


def silent(states):
    seen = set(states)
    work = list(seen)
    while work:
        state = work.pop()
        for i, count in enumerate(state):
            if count == 0:
                continue
            new = list(state)
            new[i] -= 1
            if i:
                new[0] += 1
            result = tuple(new)
            if result not in seen:
                seen.add(result)
                work.append(result)
    return seen


# Kolejność typów: A, B, C, D. Zapis to wymagany typ i przyrost całego stanu.
RULES = {
    "a": [(0, (-1, 0, 1, 0)), (2, (0, 0, 1, 0)), (3, (0, 0, 1, 0))],
    "p": [(1, (0, -1, 0, 2))],
    "r": [(2, (0, 1, -1, 0)), (1, (0, 1, 0, 0))],
    "y": [(3, (0, 1, 0, -1))],
    "b_B": [(1, (1, -1, 0, 0))],
}


def word(n):
    pieces = []
    for j in range(n):
        size = 2 ** j - 1
        pieces.extend([["a"], ["p"] * size, ["r"], ["y"] * (2 * size)])
    pieces.extend([["a"], ["b_B"] * (2 ** n - 1)])
    return list(chain.from_iterable(pieces))


def accepts(initial_a, labels):
    states = silent({(initial_a, 0, 0, 0)})
    for label in labels:
        visible = set()
        for state in states:
            for source, delta in RULES[label]:
                if state[source]:
                    visible.add(tuple(x + d for x, d in zip(state, delta)))
        states = silent(visible)
        if not states:
            return False
    return True


if __name__ == "__main__":
    for n in range(1, 5):
        labels = word(n)
        answers = accepts(n + 1, labels), accepts(n, labels)
        assert answers == (True, False) and len(labels) == 4 * 2 ** n - 3 - n
        print(f"n={n}  długość={len(labels)}  większa, mniejsza={answers}")
