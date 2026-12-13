"""Kontrola pełnego cyklu kompilatora na małych programach dwulicznikowych."""

from itertools import product


def honest_steps(program, budget):
    values = [0, 0]
    state = 0
    for _ in range(budget):
        if state == 2:
            return False
        op, counter, target, alternate = program[state]
        if op == "inc":
            values[counter] += 1
            state = target
        elif values[counter]:
            values[counter] -= 1
            state = alternate
        else:
            state = target
    return True


def largest_return(program, budget):
    best = 1
    for supply in range(budget + 1):
        frontier = {(0, (0, 0), (supply, supply))}
        for used in range(supply + 1):
            following = set()
            for state, values, complements in frontier:
                # Po wyborze wyjścia tyle pełnych obrotów grupowania jest możliwych.
                groups = min(used, *(x + y for x, y in zip(values, complements)))
                best = max(best, groups + 1)
                if state == 2 or used == supply:
                    continue
                op, i, target, alternate = program[state]
                if op == "test":
                    zeroed = list(values)
                    zeroed[i] = 0
                    following.add((target, tuple(zeroed), complements))
                direction = 1 if op == "inc" else -1
                if (direction == 1 and complements[i]) or (direction == -1 and values[i]):
                    updated = list(values)
                    updated[i] += direction
                    remainder = list(complements)
                    remainder[i] -= direction
                    successor = target if op == "inc" else alternate
                    following.add((successor, tuple(updated), tuple(remainder)))
            frontier = following
    return best


if __name__ == "__main__":
    instructions = [("inc", i, j, j) for i in range(2) for j in range(3)]
    instructions += [("test", i, j, k) for i in range(2) for j in range(3) for k in range(3)]
    checked = 0
    for program in product(instructions, repeat=2):
        for m in range(7):
            largest = largest_return(program, m)
            assert largest <= m + 1
            assert (largest == m + 1) == honest_steps(program, m), (program, m, largest)
            checked += 1
    print(f"Sprawdzone pary (program, pojemność): {checked}")
