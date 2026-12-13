"""Finite, exhaustive checks of the six-type part of the Duplicator example.

EMPIRICALLY SUPPORTED: checks only the requested finite range, not a proof.
No state-space truncation: all descendants of the finite starts are included.
Z is deliberately absent; the unbounded root argument is checked on paper.
Run: python3 WORKSPACE/experiments/duplikator_parzystosc.py --max-n 6
"""

from argparse import ArgumentParser
from collections import deque


TYPES = "BCDXPQ"
LABELS = ("tau", "b", "c")


def state(**counts):
    return tuple(counts.get(t, 0) for t in TYPES)


RULES = (
    ("B", "b", state()), ("B", "tau", state()),
    ("C", "c", state()), ("C", "tau", state()),
    ("D", "b", state(C=1)), ("D", "c", state(B=1)),
    ("D", "tau", state(B=1)), ("D", "tau", state(C=1)),
    ("X", "tau", state(B=2)), ("X", "tau", state(C=2)),
    ("P", "tau", state(B=2)), ("P", "tau", state(B=1, C=1)),
    ("Q", "tau", state(B=2)), ("Q", "tau", state(D=1)),
)


def graph(starts):
    edges = {}
    pending = deque(starts)
    while pending:
        source = pending.popleft()
        if source in edges:
            continue
        outgoing = {label: set() for label in LABELS}
        for token, label, rhs in RULES:
            index = TYPES.index(token)
            if source[index]:
                target = tuple(a + b - (i == index)
                               for i, (a, b) in enumerate(zip(source, rhs)))
                outgoing[label].add(target)
                pending.append(target)
        edges[source] = outgoing
    return edges


def saturate(edges):
    closures = {}
    for source in edges:
        reached = {source}
        pending = [source]
        while pending:
            for target in edges[pending.pop()]["tau"]:
                if target not in reached:
                    reached.add(target)
                    pending.append(target)
        closures[source] = reached
    weak = {}
    for source in edges:
        weak[source] = {"tau": closures[source]}
        for label in ("b", "c"):
            weak[source][label] = {
                target for prefix in closures[source]
                for middle in edges[prefix][label]
                for target in closures[middle]
            }
    return weak


def bisimulation_classes(weak):
    # Strong bisimulation of the fully saturated finite LTS is weak
    # bisimulation of the original LTS; tau includes the empty path.
    classes = dict.fromkeys(weak, 0)
    rounds = 0
    while True:
        identifiers = {}
        refined = {}
        for source, outgoing in weak.items():
            signature = (classes[source],) + tuple(
                frozenset(classes[target] for target in outgoing[label])
                for label in LABELS)
            refined[source] = identifiers.setdefault(signature, len(identifiers))
        rounds += 1
        if len(set(refined.values())) == len(set(classes.values())):
            return refined, rounds
        classes = refined


def capacities(s):
    b, c, d, x, p, q = s
    return (b + c + 2 * (d + x + p + q),
            b + d + 2 * (x + p + q), c + d + 2 * x + p + q)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, default=6)
    maximum = parser.parse_args().max_n
    if maximum < 0:
        parser.error("--max-n must be nonnegative")
    starts = [state(X=maximum, P=1), state(X=maximum, Q=1)]
    edges = graph(starts)
    weak = saturate(edges)
    classes, rounds = bisimulation_classes(weak)
    for n in range(maximum + 1):
        left, right = state(X=n, P=1), state(X=n, Q=1)
        target = state(B=n + 1, C=n + 1)
        expected = state(B=n, C=n, D=1) if n % 2 == 0 else target
        assert classes[left] == classes[right], ("initial pair", n)
        assert target in weak[left]["tau"], ("attack", n)
        matching = {r for r in weak[right]["tau"]
                    if classes[r] == classes[target]}
        assert matching == {expected}, ("reply", n, matching)
        observed = {r for r in weak[right]["tau"]
                    if capacities(r) == capacities(target)}
        assert observed == matching, ("observations", n)
        # A reply to nX+P after eliminating Z must have total capacity
        # 2n+2. Its source is mX+Q for some m; m<=maximum is tested here.
        root_replies = {r for m in range(maximum + 1)
                        for r in weak[state(X=m, Q=1)]["tau"]
                        if classes[r] == classes[left]}
        assert root_replies == {right}, ("finite root sample", n)
    print(f"EMPIRICALLY SUPPORTED: n=0..{maximum}; {len(edges)} states; "
          f"{rounds} refinement rounds; all checks passed.")
    print("The Z root is not exhaustively explored; its proof uses invariants.")


if __name__ == "__main__":
    main()
