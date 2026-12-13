"""Sprawdzenie gry z regułami A -a-> 0, X -a-> 2X i cichym kasowaniem."""

from functools import cache
from itertools import product


@cache
def strong(state, label):
    a, x = state
    result = set()
    if a:
        result.add((a - 1, x))
    if x:
        result.add((a, x - 1 if label == "tau" else x + 1))
    return result


@cache
def silent(state):
    a, x = state
    return tuple(product(range(a + 1), range(x + 1)))


@cache
def weak(state, label):
    if label == "tau":
        return silent(state)
    return {end for before in silent(state) for after in strong(before, label)
            for end in silent(after)}


@cache
def survives(left, right, rounds, variant):
    if rounds == 0:
        return True
    attack = strong if variant == "S" else weak
    for source, other in ((left, right), (right, left)):
        for label in ("tau", "a"):
            for target in attack(source, label):
                if not any(survives(target, reply, rounds - 1, variant)
                           for reply in weak(other, label)):
                    return False
    return True


def rank(left, right):
    a, x = left
    b, y = right
    if bool(x) != bool(y):
        return b if x else a
    if a == b:
        return None
    if not x:
        return min(a, b)
    return a + x if a > b else b + y


def decreases(left, right):
    current = rank(left, right)
    for source, other in ((left, right), (right, left)):
        for label in ("tau", "a"):
            for target in strong(source, label):
                ranks = (rank(target, reply) for reply in weak(other, label))
                if all(value is not None and value < current for value in ranks):
                    return True
    return False


if __name__ == "__main__":
    for n in range(1, 6):
        lengths = []
        for variant in ("S", "L"):
            rounds = 0
            while survives((1, n), (0, n), rounds, variant):
                rounds += 1
            lengths.append(rounds)
        assert lengths == [n + 2, 3], (n, lengths)
        print(f"n={n}  S={lengths[0]}  L={lengths[1]}")
    states = list(product(range(5), repeat=2))
    unequal = [(p, q) for p in states for q in states if rank(p, q) is not None]
    assert all(decreases(p, q) for p, q in unequal)
    print(f"Warunek spadku w S spełniony na {len(unequal)} parach.")
