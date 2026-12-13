"""Kontrola podgry po b w przykładzie T,S. Uruchom: python3 slady_i_koszt.py.

EMPIRICALLY SUPPORTED — raport dotyczy dokładnie wypisanej skończonej podgry.
Nie przycinamy generatora T. Z nS można dotrzeć wyłącznie do stanów mS z m≤n,
więc poniższy graf po usunięciu T jest domknięty na wszystkie ruchy.
"""


def classes_after_one_round(classes):
    signatures = {}
    refined = []
    for n, previous in enumerate(classes):
        on_h = frozenset({previous}) if n else frozenset()
        on_d = frozenset({previous, classes[n - 1]}) if n else frozenset()
        # Ruch cichy to postój, którego sygnaturą jest poprzednia klasa.
        signature = (previous, on_h, on_d)
        refined.append(signatures.setdefault(signature, len(signatures)))
    return refined


if __name__ == "__main__":
    maximum = 32
    classes = [0] * (maximum + 1)
    for depth in range(maximum + 1):
        assert all(
            (classes[n] == classes[m]) == (n == m or min(n, m) >= depth)
            for n in range(maximum + 1)
            for m in range(maximum + 1)
        )
        classes = classes_after_one_round(classes)
    print(f"Sprawdzono {len(classes) ** 2} par na poziomach 0–{maximum}.")
