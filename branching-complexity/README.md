# Złożoność bisymilarności rozgałęziającej normowanych BPP

Dla gramatyki i dwóch procesów na wejściu dowód daje górną granicę czasu
`F_ω` i P-trudność. Przy ustalonej liczbie typów istnieje pierwotnie
rekurencyjna granica czasu. Gramatyka może zawierać dowolną cichą generację.
Dokładna złożoność w tym przedziale pozostaje niewyznaczona.

**Zacznij od twierdzenia 1 i przykładu w części 2.** Potem wystarczą trzy
pytania. Jak znaleźć ruch, którego bieżąca kongruencja nie potrafi dopasować?
Który wektor traci przez to minimalność? Ile razy może się to zdarzyć?
[Dowód (PDF)](wynik.pdf) · [Źródło LaTeX](wynik.tex)

## Jak sprawdzić formalizację

Projekt używa Lean **4.19.0**, biblioteki standardowej i Lake. W katalogu
z tym plikiem wykonaj poniższe polecenie.

```sh
lake build
```

Dla samego dokumentu wystarczy `latexmk -pdf wynik.tex`. Plik
`lean-toolchain` przypina wersję kompilatora.

## Co dokładnie stwierdza Lean

Punktem wejścia jest `normedBPP_complexity`. Dla wszystkich normowanych
wejść stwierdza poprawność odpowiedzi, istnienie jednej pierwotnie
rekurencyjnej funkcji powiększającej argument `F_ω` oraz istnienie jednej
pierwotnie rekurencyjnej granicy dla każdego ustalonego limitu liczby
typów. Wszystkie trzy wnioski korzystają z jawnego argumentu
`LocalAnalysis`. [Main.lean](BranchingComplexity/Main.lean)

| Krok dowodu | Co sprawdza jądro Lean |
| --- | --- |
| Test kongruencji | Wzajemna osiągalność w odwracalnej sieci jest kongruencją wygenerowaną przez równania. Obraz Parikha skonstruowanej gramatyki opisuje pary końców cichych przebiegów. Formuła dla brakującej odpowiedzi sprawdza oba końce i dopuszcza postój na τ. [Reversible](BranchingComplexity/Reversible.lean) · [Parikh](BranchingComplexity/Parikh.lean) · [Presburger](BranchingComplexity/Presburger.lean) |
| Poprawność i zakończenie | Definicje reguł BPP, sumy równoległej i bisymilarności, enumeracja ograniczonych odpowiedzi i poprawność rekurencyjnego przeszukiwania. Wektor tracący minimalność ma ograniczony rozmiar. Jakościowy lemat Dicksona wyklucza nieskończoną gałąź. [Search](BranchingComplexity/Search.lean) · [Progress](BranchingComplexity/Progress.lean) · [Dickson](BranchingComplexity/Dickson.lean) |
| Czas | Każdy krok rzeczywistej gałęzi daje rozbicie zbioru wektorów na części niższego wymiaru. Stąd wynika ilościowa granica dla drzewa. Dowody obejmują rekurencję dla bloków, dominację funkcji pierwotnie rekurencyjnych przez skończone poziomy hierarchii i przejście do jej przekątnej. [Geometry](BranchingComplexity/Geometry.lean) · [Runtime](BranchingComplexity/Runtime.lean) · [Bounds](BranchingComplexity/Bounds.lean) · [Primitive](BranchingComplexity/Primitive.lean) |
| Dolna granica | Przekształcenie skończonego systemu przejść zachowuje i odzwierciedla bisymilarność. Wszystkie typy wyniku mają normę jeden. Dla zapisu z jawnymi deklaracjami wierzchołków Lean sprawdza wynik czterostanowego przetwornika czytającego wejście symbol po symbolu. [LowerBound](BranchingComplexity/LowerBound.lean) · [Logspace](BranchingComplexity/Logspace.lean) |

## Zależności od literatury i modelu kosztu

Oszacowanie jednej odpowiedzi z pracy Czerwińskiego, Hofmana i Lasoty jest
hipotezą `LocalAnalysis.bounded`. Pole `compilers` dostarcza formuły dla
wzajemnej osiągalności (Leroux) i obrazu Parikha (Verma, Seidl i Schwentick)
oraz oszacowanie wielkości małego modelu w arytmetyce Presburgera
(Klaedtke). Mając to oszacowanie, kod sam przeszukuje skończone przedziały
i zwraca świadka. Lean sprawdza poprawność tej procedury również w przypadku
zagnieżdżonych kwantyfikatorów. Powiązanie liczbowego oszacowania z publikacją
i koszt podprocedur uzasadnia część 1 dokumentu.
[SmallModel](BranchingComplexity/SmallModel.lean) · [Klaedtke](https://arxiv.org/abs/cs/0506008) · [CHL, §6.2](https://doi.org/10.1007/s00224-013-9505-9) · [Leroux, tw. 15](https://arxiv.org/abs/2210.09931) · [Verma, Seidl i Schwentick, tw. 4](https://www2.in.tum.de/bib/files/Verma05Complexity.pdf)

Koszt węzła obejmuje test, wypisanie odpowiedzi i przygotowanie dzieci.
`LocalAnalysis` wymaga jednej pierwotnie rekurencyjnej funkcji ograniczającej
ten koszt, liczbę dzieci, długości opisów i wartości współrzędnych zwróconych
równań dla **wszystkich** gramatyk. Wykonywalne przeszukiwanie nalicza jeden krok oraz podany koszt lokalny
za każdy odwiedzony węzeł. Kończy przeglądanie rodzeństwa po pierwszej
odpowiedzi akceptującej. Jądro sprawdza jego zgodność z pełną decyzją
i ograniczenie sumą kosztów całego drzewa. [Metered](BranchingComplexity/Metered.lean)

Przeliczenie rzeczywistej implementacji kompilatorów i testów na kroki maszyny
Turinga pozostaje założeniem tego modelu. Dowód działa także dla wymiaru zero.

P-trudność bisymilarności skończonych systemów przejść jest zewnętrznym
twierdzeniem wyjściowym dla redukcji. W `Logspace` graf ma jawne deklaracje
wierzchołków, a procesy zapytania są singletonami. Wariant z podaną liczbą
wierzchołków jawnego grafu (liczbą ograniczoną długością wejścia)
i gęstymi wektorami zapytania można przepisać w pamięci
logarytmicznej, wielokrotnie przeglądając wejście z jednym licznikiem
wierzchołków. Ten szczegół kodowania uzasadniamy na papierze.
[Sawa i Jančar](https://www.cai.sk/ojs/index.php/cai/article/view/397)
