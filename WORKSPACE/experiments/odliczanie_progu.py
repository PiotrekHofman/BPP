"""Kontrola pełnych skończonych aproksymant dwóch gramatyk po otwarciu.

Nie obcinamy liczności. W obu testach nie ma rzeczywistych kroków cichych
w podsystemie po otwarciu, więc puste ruchy ciche nie zmieniają poziomów.
Porównujemy zbiory osiągalnych klas dla każdej etykiety, w obu kierunkach.
Skrypt nie testuje kompilacji maszyn z resetami ani gry z generatora J.
"""

from collections import defaultdict
from functools import cache


def signatures(rules):
    """Zwróć numer klasy na podanej głębokości, obliczany tylko na żądanie."""
    identifiers = {}

    @cache
    def successors(state):
        steps = defaultdict(set)
        for token in set(state):
            context = list(state)
            context.remove(token)
            for label, rhs in rules.get(token, ()):
                steps[label].add("".join(sorted(context + list(rhs))))
        return steps

    @cache
    def classify(state, depth):
        if depth == 0:
            return 0
        signature = frozenset(
            (label, frozenset(classify(target, depth - 1) for target in targets))
            for label, targets in successors(state).items()
        )
        return identifiers.setdefault((depth, signature), len(identifiers) + 1)

    return classify


def first_rejection(classify, left, right, horizon):
    left = "".join(sorted(left))
    right = "".join(sorted(right))
    return next(
        (h for h in range(1, horizon + 1) if classify(left, h) != classify(right, h)),
        None,
    )


def old_rules(mask):
    rules = {"P": [("x", "P")], "T": [("d", "Z")]}
    if mask:
        rules["T"].append(("x", "T"))
        rules["Z"] = [("x", "Z")]
    return rules


def countdown(old):
    rules = old.copy()
    rules["T"] = [(label, rhs + "B" if label == "d" else rhs) for label, rhs in old["T"]]
    rules.update({
        "F": [("c", "FT"), ("b", "MP"), ("b", "MQ")],
        "R": [("c", "FT"), ("b", "MQ")],
        "D": [("c", "T"), ("b", "MP")],
        "B": [("b", "MP")],
        "M": [("c", "MT"), ("b", "MP"), ("b", "MQ")],
    })
    return rules


def run():
    horizon = 7
    for mask in (False, True):
        old = old_rules(mask)
        old_class = signatures(old)
        new = countdown(old)
        new_class = signatures(new)
        for n in range(4):
            old_depth = first_rejection(old_class, "P" + "T" * n, "Q" + "T" * n, horizon)
            new_depth = first_rejection(new_class, "F", "R" + "D" * n, horizon)
            equivalent = mask and n > 0
            assert old_depth == (None if equivalent else 1)
            assert new_depth == (None if equivalent else n + 2)
            assert first_rejection(new_class, "F", "F" + "D" * n, horizon) is None
            assert first_rejection(new_class, "FB", "RB" + "D" * n, horizon) is None
            print(f"mask={mask} n={n}: old={old_depth}, countdown={new_depth}")

        if mask:
            # Bez odpowiedzi z D Spoiler może zakończyć test przed odliczeniem.
            new["D"] = [("c", "T")]
            faulty = signatures(new)
            assert first_rejection(faulty, "F", "RD", horizon) == 2
    print(f"None = zgodność na wszystkich sprawdzonych poziomach 0..{horizon}.")


if __name__ == "__main__":
    run()
