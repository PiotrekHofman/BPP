"""Sprawdzenie gry L na pełnych grafach osiągalnych z testowanych wejść.

Uruchom: python3 WORKSPACE/experiments/otwarcie_i_reszty.py
EMPIRICALLY SUPPORTED — skończona kontrola wzorów z otwarcie-i-reszty.md.
"""

from functools import cache
from itertools import combinations


def verify(period, residues, maximum):
    # Wariant czterotypowy nie zawiera selektora B.
    selector = residues is not None
    labels = ("tau", "a", "b", "g")

    def strong(state):
        g, x, y, z, b = state
        if g:
            yield "g", (0, x, y, z, b)
            yield "tau", (0, x, y, z, b)
        if x:
            yield "tau", (g, x - 1, y + period, z, b)
            yield "tau", (g, x - 1, y, z + period, b)
        if y:
            yield "a", (g, x, y - 1, z, b)
            yield "tau", (g, x, y - 1, z, b)
        if z:
            yield "b", (g, x, y, z - 1, b)
            yield "tau", (g, x, y, z - 1, b)
        if b:
            yield "tau", (g, x, y, z, 0)
            for r in residues:
                yield "tau", (g, x, y + r, z + period - 1 - r, 0)

    instances = []
    for n in range(maximum + 1):
        z = (period - 1) * (n + int(selector))
        left = (1, 0, n, z, 0)
        right = (1, n, 0, 0, int(selector))
        attack_target = (0, 0, n, z, 0)
        instances.append((left, right, attack_target))

    direct = {}
    pending = [state for left, right, _ in instances for state in (left, right)]
    while pending:
        state = pending.pop()
        if state not in direct:
            direct[state] = list(strong(state))
            pending.extend(target for _, target in direct[state])

    @cache
    def silent(state):
        reachable = {state}
        for label, target in direct[state]:
            if label == "tau":
                reachable.update(silent(target))
        return reachable

    def weak(state, label):
        if label == "tau":
            return silent(state)
        return {
            end
            for before in silent(state)
            for action, after in direct[before]
            if action == label
            for end in silent(after)
        }

    steps = {s: {a: weak(s, a) for a in labels} for s in direct}
    classes = dict.fromkeys(direct, 0)
    class_count = 1
    depth = 0
    first_fail = {}
    first_fail_after_g = {}
    while True:
        for n, (left, right, target) in enumerate(instances):
            if classes[left] != classes[right]:
                first_fail.setdefault(n, depth)
            if all(classes[target] != classes[q] for q in steps[right]["g"]):
                first_fail_after_g.setdefault(n, depth)
        signatures = {}
        refined = {}
        for state in direct:
            signature = tuple(
                frozenset(classes[q] for q in steps[state][a]) for a in labels
            )
            refined[state] = signatures.setdefault(signature, len(signatures))
        if len(signatures) == class_count:
            break
        classes, class_count = refined, len(signatures)
        depth += 1

    for n in range(maximum + 1):
        if not selector:
            assert first_fail.get(n) == (None if n == 0 else 2 if n == 1 else 3)
            expected = None if n % 2 == 0 else max(2, n)
            assert first_fail_after_g.get(n) == expected
        else:
            assert (n not in first_fail_after_g) == (n % period in residues)
            if n >= 2:
                assert first_fail[n] == 3
    return len(instances)


if __name__ == "__main__":
    checked = verify(2, None, 9)
    for period in (2, 3):
        for size in range(period + 1):
            for residues in combinations(range(period), size):
                checked += verify(period, residues, 5)
    print(f"Sprawdzono {checked} instancji, każdą aż do stabilizacji na jej gramatyce.")
