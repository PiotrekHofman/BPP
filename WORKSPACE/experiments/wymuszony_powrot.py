"""Sprawdzenie sześciotypowego przykładu. Kolejność współrzędnych: A, B, C, T, P, D."""

from collections import Counter, deque
from functools import cache
from itertools import combinations_with_replacement


TYPES = "ABCTPD"
ROWS = [
    ("a", "A", "CP", "CTPD"),
    ("x", "B", "T", "TD"),
    ("y", "T", "D", "P"),
    ("p", "P", "DD", ""),
    ("r", "D", "P", ""),
    ("f", "C", "B", "BT"),
    ("g", "P", "B", "C"),
]


def vector(word):
    counts = Counter(word)
    return tuple(counts[h] for h in TYPES)


def rewrite(state, source, output):
    result = list(state)
    result[TYPES.index(source)] -= 1
    for token in output:
        result[TYPES.index(token)] += 1
    return tuple(result)


RULES = [(a, u, w) for a, u, w, _ in ROWS]
RULES += [(a, y, y+w) for a, _, w, guards in ROWS for y in guards]
RULES += [("tau", "A", "")]
RULES += [(label, h, "A") for h in TYPES[1:] for label in ("tau", "b_"+h)]


@cache
def strong(state, label):
    return {rewrite(state, u, w) for a, u, w in RULES
            if a == label and state[TYPES.index(u)]}


@cache
def silent(state):
    todo = [state]
    visited = {state}
    while todo:
        for nxt in strong(todo.pop(), "tau") - visited:
            visited.add(nxt)
            todo.append(nxt)
    return visited


@cache
def weak(state, label):
    if label == "tau":
        return silent(state)
    return {end for before in silent(state) for after in strong(before, label)
            for end in silent(after)}


def rank(left, right):
    differing = [min(a, b) for a, b in zip(left[1:], right[1:]) if a != b]
    if differing:
        return (0, 0, min(differing))
    if left == right:
        return None
    a, b, c, t, p, d = left
    return (1 + min(a, right[0]), 2*c + (b if c else 0),
            2*d + (5 if t else 1)*p + 3*t)


def ranked_attack(left, right):
    different = [i for i in range(1, len(TYPES)) if left[i] != right[i]]
    if different:
        i = min(different, key=lambda j: min(left[j], right[j]))
        source, other = (left, right) if left[i] > right[i] else (right, left)
        token = TYPES[i]
        return other, "b_" + token, rewrite(source, token, "A")

    source, other = (left, right) if left[0] > right[0] else (right, left)
    _, b, c, t, p, d = source
    if t:
        label = "p" if p else "y"
    elif c:
        if not b:
            label = "f"
        else:
            label = "r" if d else "x"
    elif d:
        label = "r"
    else:
        label = "g" if p else "a"
    _, token, output, _ = next(row for row in ROWS if row[0] == label)
    assert source[TYPES.index(token)] > 0
    return other, label, rewrite(source, token, output)


def verify_rank(size):
    states = [vector(word) for k in range(size+1)
              for word in combinations_with_replacement(TYPES, k)]
    checked = 0
    for left in states:
        for right in states:
            current = rank(left, right)
            if current is None:
                continue
            other, label, target = ranked_attack(left, right)
            for reply in weak(other, label):
                value = rank(target, reply)
                assert value is not None and value < current, (left, right, label, reply)
            checked += 1
    return checked


def non_equal_replies(smaller):
    # Gałęzie strategii Duplikatora po silnym ataku, przed pierwszym celem.
    # Ataki z prawej i ataki skasowania dodatkowego A od razu dają równość.
    for label, src, out, guards in ROWS:
        active = [y for y in guards if smaller[TYPES.index(y)]]
        if not active and smaller[TYPES.index(src)]:
            yield rewrite(smaller, src, out)
        for y in active:
            yield rewrite(smaller, y, y+out)
    for h in TYPES[1:]:
        if smaller[TYPES.index(h)]:
            yield rewrite(smaller, h, "A")


def least_exact_return(n):
    # Łączna liczność mniejszej strony nie maleje dla tej strategii.
    # Znana konkretna gra kończy się przy 2**n. Każda droga do mniejszego
    # pierwszego czystego celu mieści się więc w przeszukiwanym zbiorze.
    limit = 2**n
    start = vector("A" + "B"*(n-1))
    todo = deque([start])
    visited = {start}
    returns = set()
    while todo:
        state = todo.popleft()
        a, b, c, t, p, d = state
        if not any((a, c, t, p, d)):
            returns.add(b)
            continue
        for nxt in non_equal_replies(state):
            if sum(nxt) <= limit and nxt not in visited:
                visited.add(nxt)
                todo.append(nxt)
    assert returns and min(returns) == limit, (n, returns)
    return min(returns), len(visited)


if __name__ == "__main__":
    print("Pary z potwierdzonym spadkiem rangi:", verify_rank(2))
    for n in range(1, 5):
        j, count = least_exact_return(n)
        print(f"n={n}  najmniejszy powrót={j}  sprawdzone stany={count}")
