# Wszystkie ślady jednego słabego następnika a koszt wyłączenia akcji

**Cel.** Sprawdzić, czy pomiary oparte na całym języku skończonych śladów obejmują każde zastosowanie kryterium skończonych odpowiedzi. Pracujemy na skończonych konfiguracjach BPP w grze L. Słaby ślad jest słowem widocznym po usunięciu kroków cichych z dowolnej skończonej ścieżki. Nie wymagamy zakończenia ścieżki w martwym stanie. [Kryterium i jego pełny dowód](../examples/obserwowalne.tex)

**PROVED — zachowanie kosztu już na poziomie ω.** Ustalmy zbiór dozwolonych widocznych liter Δ, zbiór testowanych widocznych liter H i nieujemne całkowite wagi na Δ. Niech κ(x) będzie najmniejszym kosztem skończonej ścieżki po Δ i τ z x do stanu bez słabego ruchu z H. Kroki τ są darmowe. Przy braku takiej ścieżki koszt wynosi ∞. Jeśli x i y przeżywają wszystkie skończone poziomy, mają ten sam koszt.

**Dowód.** Przy różnych kosztach wybieramy stronę o mniejszym koszcie, który jest wtedy skończony. Ustalamy jedną ścieżkę realizującą minimum, z t krokami silnymi, łącznie z cichymi. Spoiler odtwarza je z tej strony. Każde pełne dopasowanie kończy się po drugiej stronie w stanie z dostępną słabą akcją z H. W przeciwnym razie dopasowana ścieżka realizowałaby koszt mniejszy od minimum po tej stronie. Spoiler przechodzi na drugą stronę i wykonuje jedną taką słabą akcję. Nie ma odpowiedzi. Jednolita dla tego ataku liczba rund jest co najwyżej t+1, również gdy niektóre wagi wynoszą zero. Przy t=0 wystarczy sam test. Dowód dotyczy L. [Addytywność i algorytm obliczania κ dla pojedynczych typów](../proof_attempts/rezerwacje.md)

**PROVED — jednolity test dla zadanych kosztów.** Skończona lista takich kosztów daje obserwację F zachowywaną na poziomie ω, o efektywnie presburgerowskim grafie. Istotnie, każdy koszt jest sumą stałych przypisanych typom z ich krotnościami. Wartość ∞ występuje dokładnie wtedy, gdy jest obecny przynajmniej jeden typ o koszcie ∞. Wartość tę można zakodować osobnym znacznikiem. Zatem z gramatyki i listy można rozstrzygnąć, czy dla każdego źródła q, etykiety i wartości F(u) słabe odpowiedzi o tej wartości zajmują skończenie wiele klas wzajemnej cichej osiągalności. Jeśli tak, kryterium daje rozstrzygalność i stabilizację L najpóźniej na ω·2. Enumerowanie list i sprawdzanie tego warunku jest półalgorytmem wykrywania gramatyk mających takie świadectwo. [Dowód testu włókien](../lemmas/obserwacje.md)

**DISPROVED — każdy taki przypadek można obsłużyć funkcją całego języka słabych śladów.** Rozważmy dokładnie reguły

$$
T\xrightarrow{\tau}T+S,\qquad T\xrightarrow b0,\qquad
S\xrightarrow hS,\qquad S\xrightarrow dS,\qquad S\xrightarrow d0.
$$

**Dowód.** Z jednego T po słabym b osiągalne są wszystkie nS (n≥0). Każdy nS dla n≥1 ma dokładnie język $\{d,h\}^*$. Każde słowo wykonują pętle jednego S. Ponieważ S nie ma kroków cichych, różne n wyznaczają różne klasy wzajemnej cichej osiągalności. Dla dowolnej funkcji zależącej wyłącznie od tego języka istnieje zatem nieskończone włókno odpowiedzi po jednym b. Nawet zastąpienie klas cichej osiągalności klasami bisymilarności nie usunęłoby tej przeszkody. Dla 1≤n<m Spoiler z nS wykonuje n razy usuwające d, a jeśli rywal odpowiedział za każdym razem, w mS zostało co najmniej jedno S. Spoiler zmienia stronę i wygrywa przez h.

**PROVED — jeden koszt rozstrzyga warunek dla całej tej gramatyki.** Weźmy Δ={b,d}, H={h}, w(b)=0, w(d)=1. Z dowolnego pT+nS koszt wynosi dokładnie n. Każde początkowe S musi zniknąć, a każdy ruch usuwa co najwyżej jedno S, kosztem jeden. Dla górnej granicy stosujemy p razy b bez generowania i n razy usuwające d. Przy ustalonym koszcie znana jest więc liczba S w odpowiedzi. Liczba T w słabym celu jest ograniczona liczbą T w ustalonym źródle. Włókno zawiera już tylko skończenie wiele konfiguracji. Stosujemy poprzedni test.

**PROVED — kontrola wyniku przykładu.** Na tej gramatyce słaba bisymilarność jest równością konfiguracji. Koszt wyznacza n, a maksymalna liczba kolejnych b wynosi p, gdyż każdy taki ruch zużywa dokładnie jedno T i żaden ruch nie tworzy dodatkowego T. Oba parametry są więc zachowane przez bisymilarność. Kierunek odwrotny wynika z identyczności stanów.

**OPEN.** Czy można znaleźć szerszą skuteczną rodzinę obserwacji, która daje świadectwa rozstrzygalności również przy nieodwracalnych zmianach sterowania z [pytania o generatory](../lemmas/obserwacje.md)?
