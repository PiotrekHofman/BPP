# Audyt uzupełnienia z rozmowy: strategie Duplikatora

## Cel, założenia i przebieg — zapis metodologiczny

13 grudnia 2026 użytkownik przekazał zapis rozmowy przeglądarkowej i poprosił o włączenie nowych ustaleń do istniejących notatek. Nie rozpoczynano nowej próby rozstrzygnięcia głównego problemu. Źródło i zrekonstruowane argumenty są w [pełnej nocie](../lemmas/strategie-duplikatora-pa.md). Załącznik pozostawiono bez zmian.

Przed przydziałem badań odczytano AGENTS, charter i całą kolekcję KNOWLEDGE. Porównano K1, K3, K6, K13, K20 i wcześniejsze nieudane próby w [przykładach reszt](../examples/otwarcie-i-reszty.md). Dwa niezależne zadania otrzymały instancje dostępnego modelu Astra, o identyfikatorze gpt-6-astra. Wskazany przez użytkownika identyfikator gpt-6.2-astra został odrzucony przez narzędzie jako nieznany; nie przypisujemy kontroli wersji 6.2.

1. **Badacz A (Archimedes):** niezależnie sprawdzić kontrprzykład dla aperiodycznego grafu, jedyność obu odpowiedzi, możliwość ataków z obu stron oraz odmienny wynik w S. Nie edytował plików.
2. **Badacz B (Socrates):** sprawdzić globalny selektor PA i lokalną półsyntezę, kwantyfikatory deklaracji $\omega$, dokładny poziom w zmodyfikowanej gramatyce oraz relację do K3/K20. Nie edytował plików.
3. **Orkiestrator:** porównanie z wcześniejszym zapisem, redakcja pełnych dowodów, sprawdzenie argumentów otrzymanych od badaczy i skończony eksperyment. Potwierdzono K1 we wstępie [pierwotnej pracy Hofmana i Totzkego](https://arxiv.org/pdf/1208.2751). Pozostałe nowe wnioski mają dowody w nocie, nie są przypisywane temu artykułowi.

## Co rzeczywiście sprawdzono

- **D1–D2 · PROVED.** Niepustość odpowiedzi z każdej pary bisymilarnej; minimum w porządku PA; zamianę uporządkowanych współrzędnych po prawym ataku; składanie dopasowań dla słabego ataku, także pustego; wystarczalność dowolnej symetrycznej bisymulacji PA bez przechodniości; różnicę między niejednolitą globalną egzystencją a efektywną lokalną półsyntezą. Opis dotyczy końca odpowiedzi, nie kodu jej ścieżki.
- **D3 · PROVED.** Pełny niezmiennik $E_h$ uwzględnia oba kierunki ataku. Dodana reguła $Y\xrightarrow\tau0$ wymaga sprawdzenia utraty $Y$ również w słabym ataku $a$, nie tylko w $b$ i $\tau$. Ten przypadek został dopisany do zredagowanego dowodu. Dla $m=0$ para $(Z,0)$ odpada na pierwszym poziomie. Ogólnie pierwszy poziom odrzucenia wynosi $m+1$, a w korzeniu $\omega+1$, więc poziomy $e_{\rm L}$ wynoszą odpowiednio $m$ i $\omega$.
- **D4 · DISPROVED — ogólna definiowalność dokładnego $H(h,p,q)$.** Sprawdzono użycie rzeczywistej obustronnej dolnej granicy z K3, a nie jednej długiej rozgrywki. PA-opis $H$ uczyniłby pierwszy poziom odrzucenia na afinicznej osi całkowitą funkcją PA o wzroście wykładniczym. To przeczy liniowemu ograniczeniu wzrostu takich funkcji. Nie wynika stąd brak PA-selektora odpowiedzi.
- **D5 · PROVED.** Zliczono siedem typów i szesnaście reguł; każdy typ znika cicho. Jawne podnoszenie pojedynczych kroków dowodzi silnej bisymulacji jądra $h$. Sprawdzono tabelę trzech addytywnych maksimów śladów, konieczność usunięcia $Z$ w pierwszej odpowiedzi, jedyność $nX+Q$, brak strat pojemności w drugiej odpowiedzi, przypadek $n=0$, obie parzystości i legalność wskazanych celów. Ślady służą wyłącznie warunkom koniecznym; wystarczalność daje silna bisymulacja.
- **D5 — zakres języka.** Podstawia się cały afiniczny zestaw wejścia i wyjścia strategii, bez rzutu po zmiennych całkowitych. Skończona kombinacja liniowych atomów jest na takiej półprostej ostatecznie stała. Wynik nie wyklucza pełnej PA ani innych znaczeń słowa „aperiodyczny”.
- **D6 · PROVED.** Ustalony priorytet w skończonej liście legalnych reguł daje graf liniowy bez kwantyfikatorów i kongruencji. Odpowiedź zachowuje jądro $h$ po silnym ataku z każdej strony. Gwarancja dotyczy jądra, w tym jednego wskazanego korzenia, nie wszystkich par słabo bisymilarnych tej gramatyki.
- **K20 — zakres istniejącego wyniku.** Selektor jest PA w progu $k$, podczas gdy $h$ rund wymaga inicjalizacji $c_0=0$, $c_{h+1}=1+dc_h$. Nie utożsamiono tego certyfikatu z dokładnym $R_h^{\rm L}$ ani z optymalnym czasem przetrwania.

**EMPIRICALLY SUPPORTED — eksperyment.** Uruchomiono [niezależną skończoną rafinację](../experiments/duplikator_parzystosc.py) dla $n=0,\ldots,6$: 1057 stanów, 15 iteracji, wszystkie kontrole przeszły. Przestrzeń wszystkich pochodnych tych startów jest wyliczona bez obcinania. Test korzenia obejmuje wyłącznie skończoną próbkę po usunięciu $Z$; nie stanowi dowodu dla jego nieograniczonej produkcji. Nie użyto formalnego systemu dowodowego i nie stosuje się statusu FORMALLY VERIFIED.

## Kuracja i końcowy audyt

Po zakończeniu kontroli badawczej powołano osobno trzy instancje Astra:

- **Curator (Noether):** promocja D1–D2 łącznie jako K23, D5–D6 jako K24; D4 jako nienumerowana konsekwencja K3. D3 pozostaje w WORKSPACE jako wariant istniejącego mechanizmu K6, bez przenoszenia całej hierarchii porządkowej K6 na zmienioną gramatykę. Powody: asymetria między graczami, istotne rozdzielenie S/L i wykluczenie fałszywego wniosku o wspólnym horyzoncie. Zaproponowano tylko dwa precyzyjne pytania otwarte.
- **Mathematical Editor (Bohr):** doprecyzowano częściową dziedzinę selektora i strażniki legalnego ataku; poprawiono indeksowanie kolejnych odpowiedzi przy ustalonym horyzoncie; przywrócono warunek początkowy $\forall t\,D(z_0,t)$ i $d\ge1$ w przywołaniu K20; rozdzielono zbiorczy status dowodów od obalonej hipotezy D4. Nie zgłoszono innej luki merytorycznej.
- **Intuition Builder (Fermat):** zachowano jeden nowy przykład ze wszystkimi regułami i dwiema wymuszonymi rundami; dodano krótki opis różnicy między utrzymywaniem bisymilarności a pomiarem czasu oraz między pojedynczym silnym krokiem a całym słabym atakiem. Nie powielano przykładu $\omega$ w KNOWLEDGE.

**Końcowy Knowledge Auditor (Anscombe, Astra):** przeczytał całą kolekcję KNOWLEDGE, łącznie z historycznymi wpisami, pełną nową notę i ten protokół. Nie znalazł luki w nowych dowodach przy wskazanych zależnościach K1/K3/K20; nie przeprowadzał ponownej certyfikacji niezwiązanych dowodów K21/K22.

Rozwiązano wszystkie cztery grupy uwag: po pytaniach o Duplikatora nazwano jawnie Spoilera w starszych pytaniach; dodano definicję silnej bisymulacji odróżniającą ją od S; usunięto sugestie konieczności całej PA i twierdzenia o niemożliwości każdej globalnej syntezy; w tabeli zależności zastąpiono niezdefiniowany techniczny skrót dotyczący pomocniczej gry opisem dodatkowego argumentu przejścia do silnych ataków, bez zmiany wyników. Audyt potwierdził brak nadmiernego powielania nowych treści.

**Kontrola redakcyjna — zapis metodologiczny.** Wszystkie 178 lokalnych odsyłaczy sprawdzonych przed dopisaniem historii miały istniejące cele, włącznie z nowymi kotwicami przykładu 12. Kontrola różnic nie wykazała błędów białych znaków. Po rozstrzygnięciu uwag uzupełniono historię; dotychczasowe datowane wpisy zachowano.
