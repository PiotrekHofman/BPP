# Redukcja osiągalności stanu maszyny resetującej do słabej nierównoważności BPP

**Cel.** Sprawdzić, czy odpowiedź wyrównująca z [przykładu K15](../examples/wymuszony-powrot-wykladniczy.md) pozwala wymuszać dowolne programy przy swobodnym wyborze ataków. Poniżej działają programy liczące minimalne zapotrzebowanie na licznikach przy odwróceniu ciągu instrukcji maszyny z resetami.

**PROVED.** Istnieje wielomianowa redukcja osiągalności stanu sterowania niedeterministycznej maszyny licznikowej z resetami do **dopełnienia** zwykłej słabej bisymilarności. Gramatyka należy do H10. Rozmiary obu początkowych konfiguracji wynoszą odpowiednio dwa i jeden. Jedynymi regułami cichymi są $H\to A$ dla wszystkich typów $H$ poza $A$ oraz $A\to0$. Prawa strona każdej reguły ma co najwyżej trzy tokeny. Oba warianty gry dają tę samą równoważność.

## 1. Minimalne zapotrzebowanie

**Założenia.** W źródle mamy skończenie wiele stanów i liczników nieujemnych. Instrukcja zmienia sterowanie i wykonuje jedną operację: zwiększenie o jeden, zmniejszenie o jeden dozwolone przy dodatniej wartości lub wyzerowanie. Pytamy, czy z $(q_{\rm in},0)$ można osiągnąć $(q_{\rm out},u)$ dla jakiegokolwiek $u$. Problem tej dokładnej postaci jest ACKERMANN-zupełny. [Jančar, twierdzenie 2 i definicja bezpośrednio przed nim](https://arxiv.org/pdf/1312.3910) · [Schnoebelen, §6, dolna granica](https://www.lsv.fr/Publis/PAPERS/PDF/phs-mfcs10.pdf)

**PROVED.** Zbudujmy odwrócony graf sterowania, startując od $q_{\rm out}$ z zapotrzebowaniem $v=0$. Dla każdej instrukcji wstecznej zmieniamy tylko jedną składową $v_i$ według tabeli.

| Instrukcja oryginalna | Minimalne zapotrzebowanie przed instrukcją, jeśli po niej potrzeba co najmniej $v_i$ |
|---|---|
| zwiększenie | $\max(0,v_i-1)$ |
| zmniejszenie | $v_i+1$ |
| wyzerowanie | $0$ przy $v_i=0$, a przy $v_i>0$ brak poprzednika |

Dla ustalonej ścieżki sterowania są to dokładnie zbiory poprzedników górnych stożków. Wynika to przez podstawienie wyniku pojedynczej instrukcji do nierówności i uwzględnienie warunku dodatniości przed zmniejszeniem. Przez indukcję po odwróconej ścieżce wyjściowa maszyna ma poszukiwany przebieg dokładnie wtedy, gdy odwrócony graf umożliwia przejście $(q_{\rm out},0)\to^*(q_{\rm in},0)$.

W odwróconym obliczeniu można przy pierwszym wierszu wybrać także pozostawienie liczby bez zmiany. Istnienie przebiegu między tymi samymi końcami pozostaje równoważne. Na dowolnym przebiegu z takim wyborem przejdźmy tę samą ścieżkę sterowania, zawsze wykonując rzeczywiste nasycone zmniejszenie. Nowy wektor jest składowo nie większy od poprzedniego na każdym etapie. Zwiększenia i nasycone zmniejszenia są monotoniczne, a kiedy większy wektor zalicza test zera, mniejszy również. Jeśli większy wektor kończy się zerem, mniejszy też. Do odwróconego grafu dodajemy świeży stan końcowy $F$ bez wyjść i przejście bez zmiany liczników z $q_{\rm in}$ do $F$. Końcowy warunek to $F$ i zerowe wszystkie liczniki. Można rozbić pętle sterowania świeżymi stanami i przejściami bez zmiany liczników.

## 2. Zwykłe reguły BPP

Typami górnymi są po jednym $Q_i$ na każdy stan sterowania, po jednym $X$ na licznik, po jednym dodatkowym stanie sterowania $R_e$ i znaczniku $T_e$ dla każdego opcjonalnego zmniejszenia oraz jeden typ $P$. Piszmy $\mathcal Q$ na zbiór wszystkich typów sterujących, łącznie z $R_e$ i $Q_F$. Każdy górny typ $H$ ma prywatne $H\xrightarrow{b_H}A$ oraz $H\xrightarrow\tau A$. Typ dolny ma $A\xrightarrow\tau0$.

Każdy wiersz $(U,w,Z)$ w tabeli produkuje własną widoczną etykietę $\ell$, bazową regułę $U\xrightarrow\ell w$ i po jednej regule $Y\xrightarrow\ell Y+w$ dla $Y\in Z$. Każdy osobny wiersz każdego wystąpienia instrukcji ma nową etykietę. Są to zwykłe reguły na jednym tokenie. Wszystkie opisane reguły razem tworzą całą gramatykę.

| Operacja w odwróconym programie | $U$ | $w$ | $Z$ |
|---|---|---|---|
| zmiana stanu bez operacji $i\to j$ | $Q_i$ | $Q_j$ | $\mathcal Q\setminus\{Q_i\}$ |
| zwiększenie $X$, $i\to j$ | $Q_i$ | $Q_j+X$ | $\mathcal Q\setminus\{Q_i\}$ |
| test $X=0$, $i\to j$ | $Q_i$ | $Q_j$ | $(\mathcal Q\setminus\{Q_i\})\cup\{X\}$ |
| początek opcjonalnego zmniejszenia $e$, $i\to j$ | $Q_i$ | $R_e$ | $\mathcal Q\setminus\{Q_i\}$ |
| dopuszczalne zużycie jednej kopii $X$ w $e$ | $X$ | $T_e$ | $(\mathcal Q\setminus\{R_e\})\cup\{T_e\}$ |
| koniec opcjonalnego zmniejszenia $e$ | $R_e$ | $Q_j$ | $\mathcal Q\setminus\{R_e\}$ |
| skasowanie znacznika $e$ poza fazą $R_e$ | $T_e$ | $0$ | $\{R_e\}$ |
| końcowy atak $h$ | $A$ | $P$ | wszystkie typy górne poza $Q_F$ |

Początkowa para to $(A+Q_{q_{\rm out}},Q_{q_{\rm out}})$. Każdy typ znika cicho, a ciche reguły schodzą po wysokościach $H>A$. Liczba typów i wierszy jest liniowa w rozmiarze jawnego programu. Rozpisanie wszystkich zbiorów $Z$ daje co najwyżej kwadratową liczbę produkcji, z uwzględnieniem nazw indeksowanych rozmiar bitowy pozostaje wielomianowy.

## 3. Z przebiegu odwróconego programu do zwycięstwa Spoilera

**PROVED.** Spoiler rozgrywa świadczący przebieg zawsze z lewej. W fazie zmniejszenia zużywa jeden $X$, jeśli tak wybrał. Jeśli powstał $T_e$, usuwa go zaraz po zmianie $R_e\to Q_j$. W źródle każdego wskazanego ruchu nie ma żadnego typu z jego zbioru $Z$.

Niech do tej pory Duplikator uzgodnił obie górne konfiguracje. W początkowej parze dolne liczności wynoszą $1,0$. Przed końcowym $h$ każdy planowany krok działa na górnym typie. Cichy prefiks odpowiedzi nie może stworzyć żadnego górnego typu, więc pozostawia niedostępnymi wszystkie reguły z $Z$. W celu z identyczną górą Duplikator musiał wykonać tę samą bazową regułę. Utrata choćby jednego górnego tokenu w cichym prefiksie lub sufiksie powoduje ubytek w górze w stosunku do planowanego celu, gdyż zastosowana reguła ma to samo źródło i tę samą prawą stronę. Zatem zgodna odpowiedź pozostawia dolne liczności $1,0$.

Po każdej odpowiedzi z różnicą na górnej współrzędnej $H$ Spoiler powtarza prywatny atak $b_H$ ze strony bogatszej w $H$. Tylko $H$ wykonuje tę etykietę. Ciche reguły mogą wyłącznie zmniejszyć liczbę $H$, a w każdym dopasowaniu trzeba poświęcić co najmniej jeden taki token. Różnica utrzymuje się i w skończonym czasie brak odpowiedzi, niezależnie od innych tokenów.

Na końcu zgodnego przebiegu góra to dokładnie $Q_F$. Lewy bazowy $h$ jest możliwy. Prawa strona nie ma dolnego $A$ ani żadnego typu ze zbioru $Z_h$. Dopasowanie wymaga cichej utraty $Q_F$ w celu wytworzenia $A$. Daje ono różnicę na $Q_F$. Zatem Spoiler wygrywa po każdej odpowiedzi. Jest to zwykła gra bez narzuconych ruchów.

## 4. Z dowolnej wygrywającej strategii do przebiegu

**PROVED.** Używamy wariantu S. Duplikator utrzymuje parę $(s+(l+1)A,s+lA)$ ze wspólną górą $s$ albo uzyskuje identyczne konfiguracje.

1. Po dowolnym prawym ataku lewa strona kasuje dodatkowy $A$ i dokładnie kopiuje ruch. Po lewym skasowaniu $A$ wystarcza postój. Równość wygrywa dla Duplikatora.
2. Na lewy bazowy ruch górny $U\to w$ z obecnym $Y\in Z$ prawa strona odpowiada przez $Y\to Y+w$, po czym cicho przepisuje zachowany $U$ na $A$. Uzyskuje identyczność. Na lewy bazowy $h$ przy obecnym $Y\in Z_h$ wystarcza samo $Y\to Y+P$. Pozostałe górne ruchy, w tym z $Y$, ciche i prywatne, dokładnie kopiuje.
3. Na lewy bazowy $h$ przy pustym $Z_h$ i $l>0$ kopiuje $A\to P$. Jedyna sytuacja, w której przepis nie podaje odpowiedzi, to bazowy $h$ przy $l=0$ i braku wszystkich $Z_h$.

Zapiszmy $I=l+s(P)$. W każdej dopasowanej rundzie niezakończonej identycznością wartość $I$ nie maleje. Przy kopiowaniu $A\to P$ odpowiedni ubytek $l$ równoważy nowy $P$. Prywatne i ciche $H\to A$ podnoszą $l$. Gdy $H=P$, równocześnie ubywa $P$, a gdy $H\ne P$, wartość $I$ rośnie. W żadnym innym wierszu $P$ nie jest źródłem bazowym. W źródle, w którym przepis nie udziela odpowiedzi, $I=0$, bo $P\in Z_h$. Przeciw dowolnej strategii wygrywającej taka sytuacja musi więc wystąpić po skończonej liczbie kroków i po drodze $I=0$. W szczególności nie było prywatnego ani cichego kasowania góry, użycia $h$ ani wyrównania przez Duplikatora.

Pozostają dokładnie bazowe górne kroki przy braku ich strażników oraz kroki $Y\to Y+w$ dodające prawą stronę. W tej części gry całkowita liczba tokenów sterowania nigdy nie maleje, ponieważ bazowa zmiana sterowania zastępuje jeden token jednym, inne bazy ich nie dotyczą, a reguły dodające tylko dokładają tokeny. Zawsze obecne jest co najmniej jedno sterowanie. Jeżeli wystąpią dwa różne typy sterowania, każdy bazowy ruch zmieniający sterowanie ma obecnego strażnika. Żaden z obecnych typów sterowania nie może już zniknąć. Taka para nigdy nie dotrze do dopuszczalnego $h$, wymagającego wyłącznego sterowania $Q_F$.

Jeśli pojawią się co najmniej dwie kopie jednego sterowania innego niż $Q_F$, pierwsza zmiana na inny typ tworzy dwa różne typy. Dotarcie do wyłącznego $Q_F$ staje się niemożliwe. Rozważmy więc fragment do pierwszej wizyty w $Q_F$ na badanej gałęzi (gdy potrzeba, $F$ jest świeży i ma jedyne wejście bez operacji). Przed tą wizytą liczność sterowania musi wynosić dokładnie jeden i reguły dodające sterowanie nie mogły wystąpić. Ostatnie przejście do pojedynczego $Q_F$ również musiało być bazowe. Po osiągnięciu $Q_F$ dodanie jego drugiej kopii nie pomaga opróżnić liczników. W tym stanie wszystkie ruchy zużycia $X$ mają obecnego strażnika $Q_F$, a utworzenie innego sterowania uniemożliwiłoby dopuszczalny $h$. Wobec końcowego wymogu zerowych liczników przy pierwszym wejściu do $Q_F$ wszystkie $X$ są już zerowe.

Zmiany jedynego sterowania przed pierwszym wejściem do $Q_F$ dają ścieżkę odwróconego programu, z wszystkimi testami zera prawdziwymi i obowiązkowymi zwiększeniami. Jedynym ruchem zmniejszającym $X$ jest jego bazowe przepisanie do $T_e$, dozwolone tylko w $R_e$. Pierwsze zużycie w tej fazie tworzy $T_e$. Kolejne zużycie blokuje ten znacznik, którego bazowe skasowanie jest zablokowane przez $R_e$. Reguły dodające same znaczniki mogą najwyżej zmusić do pominięcia zużycia. Reguły dodające z wierszy o $w=0$ niczego nie zmieniają. Wszystkie wiersze z $w$ zawierającym licznik dodają też sterowanie, co na rozważanym fragmencie wykluczyliśmy. Każda wizyta w fazie $R_e$ daje zatem dokładnie jedno opcjonalne zmniejszenie. Po pominięciu działań na znacznikach otrzymujemy ścieżkę od zerowego do zerowego wektora zapotrzebowań. Z punktu 1 wynika oryginalna osiągalność.

Gdy maszyna nie ma świadczącego przebiegu, ten sam przepis może odpowiedzieć na każdy atak, chyba że już doprowadził do identyczności. Daje więc również bezpośrednią strategię Duplikatora z każdej zakodowanej instancji ujemnej. W zwykłej grze oba kierunki wykazano przy silnych atakach i słabych odpowiedziach. Każdy słaby atak można rozwinąć na silne ruchy, a odpowiedzi na taki ciąg złożyć do jednego słabego dopasowania, dlatego ta sama równoważność obowiązuje w L.

## Konsekwencje i ograniczenia

**PROVED.** Jednolity problem zwykłej słabej bisymilarności w H10 nie ma algorytmu o czasie pierwotnie rekurencyjnym w rozmiarze jawnego wejścia. Algorytm taki rozstrzygałby przez powyższe kodowanie i odwrócenie odpowiedzi problem ze źródła. Nie narzucono Spoilerowi strategii ani pierwszego ruchu. Liczba typów gramatyki zależy od programu.

**PROVED — dowolny próg w tej samej gramatyce.** Po dodaniu dowolnego wspólnego wektora zapotrzebowania $v$ na licznikach do pary początkowej punkty 2–4 działają bez zmian. Punkt 1 zaczyna wówczas od stożka $\uparrow v$. Wynikiem jest nierównoważność dokładnie wtedy, gdy maszyna ze stanu początkowego może w stanie $q_{\rm out}$ pokryć $v$. Położenie progów w konfiguracji początkowej zachowuje jedną gramatykę dla wszystkich $v$. Dla progu $nX$ wykrywalność certyfikatu na nieskończenie wielu indeksach prowadzi, przez nierozstrzygalność ograniczoności resetowych sieci Petriego, do istnienia ustalonej gramatyki H10 bez globalnej rangi PA w jakimkolwiek skończonym wymiarze. [Dowód z pełną kolejnością kwantyfikatorów](../lemmas/brak-globalnej-rangi-006.md)

**DISPROVED.** Próba zastąpienia opcjonalnego zmniejszenia wiernym dekrementem maszyny Minsky'ego przez ten sam znacznik. Już dla kodu „zmniejsz zerowy licznik i natychmiast zaakceptuj” Spoiler może pominąć ruch $X\to T_e$, zmienić $R_e$ na stan docelowy i wygrać. W redukcji z resetów brak obowiązku jest dokładnie pokryty przez monotoniczność minimalnych zapotrzebowań. Typ $P$ zapobiega dowolnemu cichemu kasowaniu zapasu przed sprawdzeniem celu. Sam pusty wynik końcowej reguły $A\to0$ nie miałby tej własności.

**EMPIRICALLY SUPPORTED.** Wygenerowano pełne reguły kilku małych instancji, bez obcięcia liczników. Pierwsze skończone poziomy odróżniające parę w S wyniosły 3 dla pustego przebiegu, 5 dla jednego zwiększenia oraz 4 dla jednego resetu. W trzech instancjach ujemnych (brak przejść, samo zmniejszenie przy zerze, reset i zmniejszenie przy zerze) para przeżyła 5 rund. Dla zwiększenia, po którym następuje zmniejszenie, sprawdzono drzewo wskazanej strategii obejmujące wszystkie słabe odpowiedzi. Najdłuższa jego gałąź do wygranej wyniosła 8 rund. Ten ostatni pomiar daje górną granicę. [Skrypt](../experiments/maszyny_resetujace_006.py)

**Dalszy wynik · PROVED (K21).** Sama źródłowa osiągalność stanu jest rozstrzygalna. Późniejsze rozszerzenie przekształca pytanie o nieograniczoność progu w pytanie o jedną parę zwykłych BPP. [Reguły odliczania i dowód](../lemmas/odliczanie-bez-zamrazania.md)
