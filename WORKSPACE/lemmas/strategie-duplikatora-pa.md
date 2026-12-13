# Strategie Duplikatora: wybór PA, horyzont i wymuszona parzystość

**Cel i pochodzenie — zapis metodologiczny.** Opracowanie ustaleń z przekazanej 13 grudnia 2026 rozmowy przeglądarkowej „Pasted text #1”. Źródłowy, nieedytowany załącznik: /home/piotrek/.config/Code/agentSessionData/3cf64c5e-39de-436e-a843-60d1fe0baa52/attachments/c2778340-a88e-483d-825e-b8d0652778e2/Pasted text #1.txt. Poniżej zapisujemy matematyczną treść, nie dosłowną transkrypcję z uszkodzonym formatowaniem wzorów. Przed porównaniem przeczytano całą kolekcję KNOWLEDGE i sprawdzono wcześniejsze [przykłady reszt oraz nieudane próby zabezpieczenia otwarcia](../examples/otwarcie-i-reszty.md).

**Zakres i definicje.** Zwykła skończona gramatyka BPP, skończone konfiguracje, słaba bisymilarność bez warunku dywergencji. S oznacza silny atak i słabą odpowiedź, L — słaby atak i słabą odpowiedź. Strategia Duplikatora otrzymuje aktualną uporządkowaną parę, stronę, etykietę oraz cel ataku i wybiera **konfigurację końcową** odpowiedzi. Nie kodujemy całej realizującej ją ścieżki ani nie udostępniamy strategii wewnętrznej ścieżki słabego ataku. Pusty ruch cichy jest dozwolony. [Konwencje](../../KNOWLEDGE/01_DEFINITIONS.md)

**Statusy: D1–D3 oraz D5–D8 — PROVED; ogólna hipoteza D4 — DISPROVED.** Argumenty sprawdzono niezależnie; kontrolę D1–D6 opisuje [protokół audytu](../logs/audyt-strategii-duplikatora.md), a D7–D8 — [protokół iteracji o optymalnym przetrwaniu](../logs/optymalnosc-i-gestosc-duplikatora.md). D4 ma pełny dowód negatywnego wyniku o wspólnym opisie dokładnych horyzontów. Osobno oznaczono definicje, otwarte pytania i skończony eksperyment. Żaden wynik nie dotyczy symulacji.

## 1. Jedna wygrywająca strategia PA dla wszystkich par bisymilarnych

**Twierdzenie D1 — PROVED.** Dla każdej ustalonej gramatyki istnieje jedna pozycyjna strategia Duplikatora o grafie PA, wygrywająca ze wszystkich par bisymilarnych, wspólna dla S i L. Nie zakładamy normowalności ani normy zero.

**Dowód.** Z K1 mamy formułę PA $B(p,q)$ dla relacji $\approx$ w tej ustalonej gramatyce oraz efektywną formułę $W_a(q,z)$ dla słabego ruchu. Istnienie pierwszej formuły nie oznacza algorytmu obliczającego ją z gramatyki. [Podstawa K1](../literature/podstawy.md) · [Źródło pierwotne: Hofman–Totzke, wstęp i lemat 3.6](https://arxiv.org/pdf/1208.2751)

Ustalmy porządek $\prec$ na $\mathbb N^d$: najpierw suma współrzędnych, następnie porządek leksykograficzny. Jest PA i każdy niepusty podzbiór ma najmniejszy element: najpierw minimalizujemy sumę, a na danej sumie mamy skończenie wiele wektorów. Dla lewego ataku $p\Rightarrow_a p'$ wybieramy najmniejszy element

$$
D_a(q,p')=\{z:W_a(q,z)\land B(p',z)\}.
$$

Graf wyboru to

$$
\Sigma_a(q,p',q')\ \Longleftrightarrow\
W_a(q,q')\land B(p',q')\land
\neg\exists z\bigl(W_a(q,z)\land B(p',z)\land z\prec q'\bigr).
$$

$\Sigma_a$ jest grafem funkcji częściowej o dziedzinie $\{(q,p'):\exists z\,W_a(q,z)\land B(p',z)\}$. Pełny graf lewej odpowiedzi na legalny atak w L, na dziedzinie par bisymilarnych, to $B(p,q)\land W_a(p,p')\land\Sigma_a(q,p',q')$. W S zastępujemy strażnik ataku relacją silnego kroku. Po prawym ataku zamieniamy strony.

Dla $p\approx q$ i legalnego ataku zbiór jest niepusty. Dla ataku słabego dopasowujemy kolejno jego kroki silne; ciche odpowiedzi i jedna odpowiedź widoczna składają się w słabą odpowiedź o żądanej etykiecie. Dla pustego ataku cichego wystarczy postój. Każda wybrana odpowiedź zachowuje $B$. Atak prawy obsługujemy przez zamianę stron. Indukcja po liczbie rund daje brak przegranej Duplikatora; nieskończona gra jest jego wygraną. Ta sama funkcja działa dla podzbioru ataków silnych. ∎

**Twierdzenie D2 — PROVED; efektywność lokalna.** Istnieje półprocedura, która dla każdej podanej pary bisymilarnej kończy się opisem wygrywającej strategii PA dla tej pary w obu grach.

**Dowód.** Wyliczamy formuły symetrycznych relacji $E$ i sprawdzamy w PA zawieranie korzenia oraz obustronne warunki słabej bisymulacji dla silnych ataków. Dla korzenia bisymilarnego poszukiwanie trafi najpóźniej na formułę samej bisymilarności. Zastępujemy $B$ przez znalezione $E$ w selektorze minimum i w strażniku jego dziedziny. Składanie dopasowań działa również dla dowolnej takiej bisymulacji $E$, bez założenia jej przechodniości. Strategia pozostaje w $E$. Dla pary nierównoważnej wyszukiwanie nie znajduje certyfikatu. Nie obliczamy w ten sposób jednej globalnej strategii na wszystkich zwycięskich pozycjach danej gramatyki. ∎

**Granica wniosku — decyzja metodologiczna.** Definiowalność grafu końcowego wyboru nie jest twierdzeniem o PA-kodowaniu dowolnie długiej ścieżki realizującej odpowiedź. Po wybraniu osiągalnego końca skończoną ścieżkę można odnaleźć przez enumerację wykonań.

## 2. Deklaracja $\omega$ nie jest nieskończoną konfiguracją

**Definicja.** Przy ustalonym ataku do $p'$ i źródle odpowiedzi $q$ deklaracja „$\omega$” oznacza tu

$$
\forall h\in\mathbb N\ \exists z\in\mathbb N^d\
\bigl(W_a(q,z)\land (p',z)\in R_h^{\rm L}\bigr).
$$

Żądany skończony horyzont jest podany **przed** wyborem odpowiedzi. Nie zamieniamy tego na $\exists z\,\forall h$, nie dopuszczamy rzeczywistego tokenu o liczności $\omega$ i nie zmieniamy reguł zwykłej gry.

**Przykład D3 — PROVED.** Weźmy siedem reguł na trzech typach:

$$
A\xrightarrow a0,\quad A\xrightarrow\tau0,\quad
Z\xrightarrow\tau Z+A\mid0,\quad
Y\xrightarrow\tau Y+A\mid0,\quad Y\xrightarrow b0.
$$

Każdy typ może zniknąć cicho. Po lewym ataku $Y+Z\xrightarrow b Z$ z pary $(Y+Z,Y)$ zbiór odpowiedzi składa się dokładnie ze stanów $mA$, $m\ge0$. Zachodzi

$$
(Z,mA)\in R_m^{\rm L}\setminus R_{m+1}^{\rm L},\qquad
(Y+Z,Y)\in R_\omega^{\rm L}\setminus R_{\omega+1}^{\rm L}.
$$

Zatem $e_{\rm L}(Z,mA)=m$ i $e_{\rm L}(Y+Z,Y)=\omega$. Liczba dalszych rund do pierwszego niedopasowania w pierwszej parze wynosi $m+1$.

**Dowód dolnych granic, obejmujący obie strony.** Na stanach z co najwyżej jednym $Z$ i jednym $Y$ oznaczmy przez $s$ zapas równy liczbie $A$ bez $Z$, a równy $\infty$ przy obecnym $Z$. Dla $h\ge0$ niech $E_h$ łączy stany o tej samej obecności $Y$, przy czym z obecnym $Y$ dopuszczamy dowolne zapasy, a bez niego wymagamy $\min(s,h)=\min(t,h)$.

Bez $Y$ słabe $\tau$ może pozostawić generator albo dowolny dostępny zapas skończony; słabe $a$ dodatkowo zużywa jedną jednostkę zapasu skończonego. Równe obcięcia na $h+1$ pozwalają odtworzyć każdy końcowy zapas poniżej $h$ dokładnie, a każdy większy przez zapas co najmniej $h$. Przy obu $Y$ i zachowaniu $Y$ w celu odpowiedź także zachowuje $Y$; widoczne $a$ można przygotować przez cichą produkcję $A$. Jeśli cel nie zawiera już $Y$, etykietą ataku może być $b$, $\tau$ lub $a$ z cichym usunięciem $Y$ w prefiksie albo sufiksie. W każdym przypadku odpowiadający $Y$ może przygotować dowolny skończony zapas, wykonać wymagany odczyt, jeśli jest widoczny, i usunąć $Y$ oraz ewentualne $Z$. Wybieramy zapas, którego obcięcie na $h$ zgadza się z celem ataku. Argument jest symetryczny. Zatem każdy atak z pary w $E_{h+1}$ ma odpowiedź do $E_h$. Ponieważ $E_0\subseteq R_0^{\rm L}$, indukcja daje $E_h\subseteq R_h^{\rm L}$.

**Dowód górnych granic.** Z $Z$ można wykonać $m+1$ kolejnych słabych $a$, zachowując $Z$. Z $mA$ nie można ich dopasować. W korzeniu lewy atak $b$ ma tylko skończone odpowiedzi $mA$, z których żadna nie pozostaje z $Z$ w $R_\omega^{\rm L}$. ∎

**PROVED — realizacja deklaracji.** Rodzina odpowiedzi $z(h)=hA$ ma graf PA i zapewnia $h$ dalszych rund. Nie ma najlepszej skończonej odpowiedzi. Mechanizm był już obecny w K6; dodatkowe $Y\xrightarrow\tau0$ zapewnia tutaj normę zero wszystkich typów, dlatego dolną granicę sprawdzono ponownie.

## 3. Parametr horyzontu a parametr certyfikatu

**PROVED — ustalony horyzont.** Dla każdego ustalonego $h$ K1 daje formułę $R_h^V$; wybór minimum zapewnia PA-selektor odpowiedzi do $R_h^V$ wszędzie, gdzie taka odpowiedź istnieje. Z pary w $R_h^V$, dla $h\ge1$, kolejno wybieramy odpowiedzi do $R_{h-1}^V,\ldots,R_0^V$. Dla $h=0$ nie wykonujemy żadnej rundy. Skończony zestaw tych selektorów daje strategię przetrwania z zadanym skończonym licznikiem pozostałych rund. To nie jest twierdzenie o jednej formule dla nieograniczonego zmiennego $h$.

**Propozycja warunku wystarczającego — PROVED.** Gdyby dla danej gramatyki relacja
$H(h,p,q)\Longleftrightarrow(p,q)\in R_h^{\rm L}$ miała jeden graf PA, minimum zbioru $\{z:W_a(q,z)\land H(h,p',z)\}$ dawałoby jeden PA-selektor zależny od żądanego horyzontu. Niepustość dla każdego $h$ byłaby wtedy warunkiem PA. Nie wolno wyprowadzić założenia o $H$ z PA-definiowalności każdego osobnego $R_h^{\rm L}$.

**D4 — DISPROVED: każda ustalona BPP ma wspólny opis PA relacji $H$.** Korzystamy z K3: w jednej ustalonej gramatyce skończony czas pierwszego niedopasowania na afinicznej rodzinie $z_n=((n+1)A,nA)$ rośnie jak $\Theta(2^n)$. Gdyby istniała powyższa formuła $H$, graf funkcji

$$
f(n)=\min\{h:\neg H(h,z_n)\}
$$

byłby PA: zapisujemy $\neg H(h,z_n)$ i $\forall j<h\,H(j,z_n)$. Funkcja jest wszędzie określona na $n\ge1$, bo te pary są nierównoważne i mają skończone poziomy. Każda naturalna funkcja PA jednej zmiennej rośnie co najwyżej liniowo: w semiliniowym rozkładzie grafu okres o zerowej współrzędnej wejścia musi mieć także zerową współrzędną wyjścia, inaczej graf nie byłby funkcyjny. Stosunki przyrostu wyjścia do dodatniego przyrostu wejścia dla pozostałych, skończenie wielu okresów mają wspólną granicę. Uwzględnienie skończenie wielu baz daje $f(n)=O(n+1)$. Sprzeczność. [K3 i pełny przykład](../examples/hierarchia.tex)

**Istniejący wynik K20 — PROVED; zakres przywołania.** Dla gramatyki na $d\ge1$ typach i pary $z_0\in R_\omega^{\rm L}$ istnieje certyfikat PA $D(z,t)$ z parametrem **progu** $t$, spełniający $\forall t\,D(z_0,t)$ oraz warunek: z $D(z,1+dk)$ każdy atak ma odpowiedź do $D(z',k)$. Wybór takiej odpowiedzi jest PA w zmiennych pozycji, ataku i $k$. Aby otrzymać $h$ rund, używa się $c_0=0$, $c_{h+1}=1+dc_h$: zaczynamy w $D(z_0,c_h)$, a pierwsza odpowiedź dla $h\ge1$ ma prowadzić do $D(z_1,c_{h-1})$. Dla $d>1$ jest to $c_h=(d^h-1)/(d-1)$; dla $d=1$ jest to $h$. Podstawienie $k=c_h$ nie daje automatycznie grafu PA w $h$. Ten certyfikat nie jest dokładnym grafem wszystkich aproksymant i nie stwierdza optymalności. [Dowód i algorytm K20](decyzja-pierwszego-poziomu-granicznego.md)

**OPEN.** Czy przy ustalonym słabym ataku w każdej BPP, jeśli dla każdego $h$ istnieje skończona odpowiedź pozostawiająca parę w $R_h^{\rm L}$, istnieje PA-funkcja samego $h$ wybierająca taką odpowiedź? Pytanie dotyczy wyłącznie końca tej jednej odpowiedzi; pełna strategia maksymalizująca dalsze przetrwanie jest mocniejszym, osobnym wymaganiem. Brak PA-opisu dokładnego $H$ sam w sobie nie obala tego selektora. D3 daje przypadek dodatni, a K20 daje selektor z inną parametryzacją.

## 4. Fragment liniowy bez kwantyfikatorów i kongruencji

**Definicja lokalna.** „Aperiodyczny graf” oznacza w tej nocie skończoną kombinację boolowską liniowych równości i nierówności o stałych współczynnikach całkowitych, bez kwantyfikatorów i predykatów modularnych. Równoważnie jest to skończona unia zbiorów punktów naturalnych wielościanów wymiernych. Nazwa nie jest twierdzeniem o wszystkich znaczeniach aperiodyczności spotykanych w literaturze. Samo pominięcie symbolu kongruencji z pełnej logiki PA nie ogranicza języka: parzystość wyraża $\exists k\ n=k+k$.

**D5 — PROVED.** Istnieje gramatyka BPP na siedmiu typach, z szesnastoma regułami i cichym znikaniem każdego typu, oraz jedna bisymilarna para początkowa, z której żadna pozycyjna wygrywająca strategia Duplikatora w L nie ma aperiodycznego grafu końcowego wyboru.

Reguły sześciotypowego rdzenia są następujące:

$$
\begin{array}{ll}
B\xrightarrow b0,\quad B\xrightarrow\tau0,&
C\xrightarrow c0,\quad C\xrightarrow\tau0,\\
D\xrightarrow b C,\quad D\xrightarrow c B,&
D\xrightarrow\tau B\mid C,\\
X\xrightarrow\tau2B\mid2C,&
P\xrightarrow\tau2B\mid(B+C),\\
Q\xrightarrow\tau2B\mid D.&
\end{array}
$$

Dodajemy $Z\xrightarrow\tau Z+X\mid0$. Typy są lokalne dla tego przykładu i nie są utożsamiane z typami D3.

### 4.1. Rzeczywista bisymilarność par początkowych

**PROVED.** Niech $h$ będzie addytywną mapą zastępującą $D$ przez $B+C$, $Q$ przez $P$ i zachowującą pozostałe typy. Jądro równości $h(p)=h(q)$ jest silną bisymulacją. Istotnie, każda reguła odpowiada jednemu silnemu krokowi w obrazie. Każdy krok z obrazu można podnieść z dowolnej konfiguracji o tym obrazie: zużycie $B$ lub $C$ pochodzącego z $D$ realizuje odpowiednia reguła $D$, a rozwinięcie $P$ pochodzącego z $Q$ realizuje $Q\to2B$ albo $Q\to D$. Dla innych typów kopiujemy tę samą regułę. Dotyczy to także $\tau$ i obu stron. Zatem $D\sim B+C$, $P\sim Q$, $nX+P\sim nX+Q$ oraz $Z+P\sim Z+Q$, gdzie $\sim$ oznacza silną bisymilarność.

### 4.2. Odpowiedź zależna od parzystości jest jedyna

**PROVED.** Z $(p_n,q_n)=(nX+P,nX+Q)$ dla każdego $n\ge0$ legalny jest lewy słaby atak cichy do $t_n=(n+1)B+(n+1)C$. Dla parzystego $n$ rozwijamy $P$ do $B+C$ i po $n/2$ kopii $X$ do każdego koloru. Dla nieparzystego $n$ rozwijamy $P$ do $2B$, $(n-1)/2$ kopii $X$ do $2B$ i $(n+1)/2$ do $2C$.

Niech $M$ oznacza maksymalną długość widocznego śladu, a $b_{\max},c_{\max}$ maksymalne długości śladów złożonych z samej wskazanej litery. Są zachowane przez słabą bisymilarność i addytywne: każdy przebieg rozkłada się na potomków tokenów początkowych, a maksymalizujące przebiegi można kolejno wykonać.

| Typ | $M$ | $b_{\max}$ | $c_{\max}$ |
|---|---:|---:|---:|
| $B$ | 1 | 1 | 0 |
| $C$ | 1 | 0 | 1 |
| $D$ | 2 | 1 | 1 |
| $X$ | 2 | 2 | 2 |
| $P,Q$ | 2 | 2 | 1 |

Dla $t_n$ różnica $\Delta=b_{\max}+c_{\max}-M$ jest zerem. Dla każdej odpowiedzi z $q_n$ wynosi $2x+q$, gdzie $x,q$ są licznościami $X,Q$. Muszą więc zniknąć wszystkie $X$ i $Q$. Początkowa wartość $M(q_n)=2n+2$ zgadza się z $M(t_n)$, a każdy cichy ruch tylko zachowuje albo obniża $M$. Nie wolno zatem skasować żadnego $B,C$ ani rozwinąć $D$ cicho. Pozostają dokładnie formy

$$
2kB+2(n-k)C+D,\qquad
(2k+2)B+2(n-k)C,\qquad 0\le k\le n.
$$

Porównanie obu osobnych maksimów z $n+1$ wymusza w pierwszej formie $k=n/2$, a w drugiej $k=(n-1)/2$. Jedyną bisymilarną odpowiedzią jest zatem

$$
r_n=
\begin{cases}
nB+nC+D,&n\text{ parzyste},\\
(n+1)B+(n+1)C,&n\text{ nieparzyste}.
\end{cases}
$$

Obie odpowiedzi są legalne i rzeczywiście bisymilarne z $t_n$, przez $D\sim B+C$. Dla $n=0$ odpowiedzią jest pojedyncze $D$.

### 4.3. Jedna para wymusza wszystkie indeksy

**PROVED.** Z korzenia $(Z+P,Z+Q)$ Spoiler wykonuje lewy słaby atak cichy do $nX+P$. Każda wygrywająca odpowiedź musi być bisymilarna z tym celem: inaczej dalsza gra nie może być wygrywająca dla Duplikatora. Nie może zachować $Z$, gdyż $Z$ daje nieograniczone długości widocznych śladów, a cel ma skończone $M=2n+2$.

Pozostały prawy stan zawiera tylko $X,Q,D,B,C$, przy liczności $q$ typu $Q$ należącej do $\{0,1\}$. Z tabeli i równości obserwacji z $nX+P$ otrzymujemy

$$
2x+q=2n+1,\qquad q+2d+b+c=1.
$$

Pierwsze równanie wymusza $q=1,x=n$, drugie daje $d=b=c=0$. Jedyną odpowiedzią jest $nX+Q$, a jest ona legalna. Następny atak to ten z §4.2. Każdy indeks jest więc osiągany w dwóch rundach z jednego korzenia.

### 4.4. Sprzeczność z aperiodycznym grafem

**PROVED.** Podstawmy do grafu strategii na lewy atak cichy afiniczne argumenty

$$
(p,q,p',q')=
\bigl(nX+P,\ nX+Q,\ (n+1)B+(n+1)C,\ nB+nC+D\bigr).
$$

Przynależność zachodzi dokładnie dla parzystych $n$. Po takim podstawieniu każda liniowa równość lub nierówność ma wartość logiczną stałą dla wszystkich dostatecznie dużych $n$, a więc także dowolna skończona kombinacja tych warunków. Nie może ona wycinać dokładnie liczb parzystych. Sprzeczność dowodzi D5. Nie używamy rzutu wielościanu po zmiennych całkowitych: właśnie rzut mógłby wprowadzić modularność. ∎

### 4.5. Ta sama para dopuszcza aperiodyczną obronę w S

**D6 — PROVED.** W S Duplikator może utrzymywać $h(p)=h(q)$ z §4.1. Po każdym silnym ataku wybiera pierwszą w ustalonym porządku spośród skończonej listy silnych reguł odpowiedzi zachowujących tę równość. Legalność reguły i równość obrazów celu są liniowe. Wykluczenie wcześniejszych reguł jest skończoną kombinacją boolowską takich warunków. Graf selektora jest zatem aperiodyczny. Silna odpowiedź jest dozwoloną odpowiedzią słabą, a silna bisymulacja gwarantuje istnienie kandydata po ataku z dowolnej strony. Dotyczy to wszystkich par jądra $h$, w szczególności wskazanego korzenia; nie twierdzimy, że jądro jest całą słabą bisymilarnością gramatyki.

**OPEN.** Czy każda bisymilarna para dowolnej BPP ma wygrywającą pozycyjną strategię Duplikatora o takim aperiodycznym grafie w S? D5 tego nie rozstrzyga. Rozpisanie słabego ataku na wiele rund zmienia informację i momenty odpowiedzi.

## 5. Zależności, nieudane wnioskowania i kontrola obliczeniowa

**Zależności — zapis metodologiczny.** D1–D2 korzystają z K1 i minimum w porządku PA. D3 ma samodzielny dowód obustronnego dopasowania obcięć; porównanie z wcześniejszą wiedzą prowadzi do K6 i K20. D4 zależy od K3 oraz liniowego ograniczenia funkcji PA. D5–D6 korzystają tylko z podanych reguł, zachowania śladów, addytywności trzech maksimów, jądra $h$ i ograniczenia liniowych formuł na afinicznej półprostej. Nie korzystają z K21 ani z K22.

**Nieudane wnioskowania — zapis metodologiczny.** Nie przenosimy D1 na optymalność w pozycjach przegrywających. Nie zamieniamy $\forall h\exists z$ na $\exists z\forall h$. Nie wnioskujemy o wspólnej formule $H$ z jej pojedynczych przekrojów. Nie przenosimy D5 z L do S. Wcześniejszy K13 dotyczył odpowiedzi na wybrane otwarcie w parze, z której Spoiler mógł wygrać inaczej; tutaj silna bisymulacja jądra $h$ zabezpiecza rzeczywistą wygraną Duplikatora z korzenia.

**EMPIRICALLY SUPPORTED — wyłącznie zakres skończonego testu.** [Program](../experiments/duplikator_parzystosc.py) wylicza wszystkie pochodne sześciotypowych startów dla zadanej granicy $n$, bez obcinania przestrzeni pochodnych. Nasyca kroki do słabych i oblicza bisymilarność przez rafinację. Dla $n=0,\ldots,6$, na 1057 stanach i po 15 krokach rafinacji potwierdził bisymilarność $p_n,q_n$, legalność ataków, jedyność odpowiedzi $r_n$ i zgodność testu trzech obserwacji. Dla pierwszej odpowiedzi z korzenia sprawdzono tylko źródła $mX+Q$ z $0\le m\le6$. Nie przeszukiwano nieskończonego generatora $Z$; pełna jedyność pierwszej odpowiedzi wymaga dowodu z §4.3. Eksperyment nie zastępuje żadnego dowodu.

## 6. Osiągane optimum z jednej ustalonej pary

**Cel — zapis metodologiczny.** Doprecyzowanie prośby o strategię Duplikatora, która przetrwa „jak najdłużej”. Ustalamy gramatykę, wariant $V\in\{\mathrm S,\mathrm L\}$ i parę początkową $x_0$. Nie zakładamy skończonego rozgałęzienia słabych odpowiedzi. Wynik poniżej dotyczy gwarancji od tego startu, nie jednoczesnej optymalności w każdej podgrze.

**Definicja.** Wartość $g_{x_0}(\delta)\in\mathbb N\cup\{\infty\}$ strategii Duplikatora to największa liczba rund, którą gwarantuje ona bez przegranej przeciw wszystkim zachowaniom Spoilera. Wartość $\infty$ oznacza, że strategia w ogóle nie przegrywa, także gdy gra kończy się brakiem ataku. Jeśli strategia przegrywa w jakimkolwiek przebiegu, istnieje najkrótszy taki skończony przebieg długości $r\ge1$, więc $g_{x_0}(\delta)=r-1$. Nie jest to wysokość porządkowa drzewa gry ani czas najdłuższego korzystnego przebiegu. Strategia optymalna osiąga maksimum tych wartości wśród wszystkich strategii, również zależnych od historii.

**D7 — PROVED.** Każdą strategię z $x_0$ można zastąpić pozycyjną strategią PA o co najmniej takiej samej wartości $g_{x_0}$. W szczególności, jeśli istnieje strategia optymalna w powyższym sensie, istnieje optymalna strategia pozycyjna PA.

**Konstrukcja dla ustalonego $N<\infty$.** Z K1 wszystkie $R_0^V,\ldots,R_N^V$ mają formuły PA. Definiujemy skończenie wartościowaną funkcję

$$v_N(x)=\max\{i\in\{0,\ldots,N\}:x\in R_i^V\}.$$

Jej graf jest PA: dla $i<N$ poziom $i$ to $R_i^V\setminus R_{i+1}^V$, a poziom $N$ to $R_N^V$. Po lewym ataku do $p'$ ze źródłem odpowiedzi $q$ maksymalizujemy $v_N(p',z)$ wśród wszystkich legalnych $z$. Maksimum istnieje, gdy odpowiedzi są niepuste, ponieważ wartości należą do skończonego zbioru. Zbiór maksymalizatorów opisuje formuła PA

$$
C_{N,a}(p',q,z)\ \Longleftrightarrow\ W_a(q,z)\ \land\
\bigwedge_{i=1}^{N}
\left[(\exists u\ W_a(q,u)\land R_i^V(p',u))\ \Longrightarrow\ R_i^V(p',z)\right].
$$

Wybieramy najmniejszy taki $z$ w porządku liczba tokenów–leksykograficznie z §1. Graf to $C_{N,a}(p',q,z)\land\neg\exists u\,(C_{N,a}(p',q,u)\land u\prec z)$. Po prawym ataku stosujemy symetryczną formułę do pary wynikowej $(z,q')$. Pełny graf obejmuje strażnik legalności ataku w wariancie $V$. Dziedzina zawiera **wszystkie** legalne wyzwania mające jakąkolwiek legalną odpowiedź; gdy odpowiedzi brak, Duplikator przegrywa, nie zwracamy fikcyjnej konfiguracji. Dla $N=0$ koniunkcja jest pusta i wybieramy najmniejszą legalną odpowiedź.

Jeżeli bieżące $v_N(x)=k\ge1$, to $x\in R_k^V$. Każdy legalny atak z dowolnej strony ma więc odpowiedź z parą wynikową w $R_{k-1}^V$. Nasz wybór maksymalizujący ma zatem $v_N(x')\ge k-1$. Rozpoczynając z $x_0\in R_N^V$, po $j\le N$ udanych rundach zachowujemy $v_N(x_j)\ge N-j$. Przed każdą z pierwszych $N$ rund dodatni poziom zapewnia istnienie odpowiedzi. Jeśli Spoiler nie ma ataku, Duplikator już wygrał. Tak skonstruowana **pozycyjna**, bez dodatkowego licznika, strategia $\delta_N$ gwarantuje $N$ rund jednocześnie ze wszystkich par $R_N^V$.

**Zastąpienie dowolnej strategii.** Gdy $g_{x_0}(\delta)=N<\infty$, definicja skończonych aproksymant przez indukcję daje $x_0\in R_N^V$, także dla strategii zależnej od historii. Stosujemy $\delta_N$. Gdy $g_{x_0}(\delta)=\infty$, para jest bisymilarna; D1 daje pozycyjną strategię PA wygrywającą bez końca. Jeśli wyjściowa strategia osiągała maksimum, nowa nie może go przekroczyć, więc także jest optymalna. ∎

**Konsekwencja D7 — PROVED.** Dla danego $V$ są dokładnie trzy przypadki:

1. $x_0\notin R_\omega^V$: istnieje jedyne $N$ z $x_0\in R_N^V\setminus R_{N+1}^V$. Optymalna gwarancja wynosi $N$ i osiąga ją $\delta_N$.
2. $p_0\approx q_0$: gwarancja $\infty$ jest osiągana przez strategię PA.
3. $x_0\in R_\omega^V$ i $p_0\not\approx q_0$: dla każdego skończonego $N$ istnieje strategia PA gwarantująca $N$, ale **żadna** strategia nie jest optymalna. Każda przegrywa w pewnym skończonym przebiegu, a jej skończoną gwarancję można poprawić.

Istnieje półprocedura syntezy osiąganego optimum: równolegle szukamy pierwszego odrzucenia w skończonych $R_i^V$ i certyfikatu bisymulacji z D2. Pierwsze wyszukiwanie zwraca $\delta_N$, drugie strategię wygrywającą. W trzecim przypadku oba nie kończą się. Nie jest to algorytm rozstrzygający istnienie optimum.

**Granice i nieudane rozszerzenia — zapis metodologiczny.** Równe są zbiory osiągalnych dolnych gwarancji $h$ (istnieje strategia o wartości co najmniej $h$), nie twierdzimy równości zbiorów dokładnych wartości wszystkich strategii. Formuła $\delta_N$ zależy od ustalonej stałej $N$; nie zbudowaliśmy jednej formuły z nieograniczonym wejściem $N$. Jej wartość pomocnicza jest obcięta na $N$, dlatego po nieoptymalnym ataku Spoilera może nie maksymalizować dalszego czasu w nowej podgrze. D7 nie rozstrzyga też deklaracji $\omega$ z §2: tam horyzont jest dodatkowym wejściem przed odpowiedzią. Przykład D3 realizuje trzeci przypadek trichotomii w L. Braku wspólnego PA-opisu dokładnych poziomów z D4 nie wolno zamieniać na kontrprzykład do D7 ani do otwartego selektora z §3.

**Zależności.** K1 → skończony graf $v_N$ → selektor maksymalizatora → nieutracenie więcej niż jednego poziomu na rundę. D1 i charakterystyka zwycięskich par przez $\approx$ obsługują wartość $\infty$. D2 daje dodatnią gałąź półsyntezy. Nie korzystamy z K20–K22 ani z domknięcia przez konfiguracje nieskończone.

## 7. Jeden selektor horyzontu istnieje dokładnie wtedy, gdy wystarczy rodzina afiniczna

**D8 — PROVED.** Przy ustalonych $q,a,p'$ połóżmy $A_h=\{z:W_a(q,z)\land R_h^{\rm L}(p',z)\}$. Istnienie funkcji PA $f:\mathbb N\to\mathbb N^d$ z $f(h)\in A_h$ dla każdego $h$ jest równoważne istnieniu $b,v\in\mathbb N^d$ z

$$\forall h\ge0\qquad b+hv\in A_h.$$

Dopuszczamy $v=0$: wtedy jedna odpowiedź należy do $R_\omega^{\rm L}$, niekoniecznie jest bisymilarna z celem ataku. Równoważność nie rozstrzyga, czy takie $b,v$ zawsze istnieją przy $\forall h\ A_h\ne\varnothing$.

**Dowód.** Graf całkowitej funkcji PA jest skończoną sumą zbiorów liniowych. Ponieważ jego pierwsza współrzędna jest nieograniczona, pewien składnik ma bazę $(r,b)$ i okres $(M,v)$ z $M\ge1$. Ustawiając pozostałe współczynniki okresów na zero, otrzymujemy dla każdego $h\ge0$ punkt $(r+Mh,b+hv)$ grafu. Zatem $b+hv=f(r+Mh)\in A_{r+Mh}\subseteq A_h$, ponieważ rodzina $A_h$ maleje i $r+Mh\ge h$. W drugą stronę funkcja afiniczna ma graf PA. Jeśli rodzinę afiniczną znamy dopiero od $h_0$, zastępujemy bazę przez $b+h_0v$: nowy wyraz o indeksie $h$ należał do $A_{h+h_0}\subseteq A_h$. Nie potrzeba osobnych wyjątków. ∎

**PROVED — dokładna luka na półprostej K20.** Załóżmy, że $z_n=b+nv$ jest legalną rodziną odpowiedzi z $v\ne0$, a dla każdego $h$ cały dostatecznie odległy ogon spełnia $p'\,R_h^{\rm L}\,z_n$. Dla każdego $h$ dwa kolejne wyrazy takiego ogona i kongruencja oraz przechodniość $R_h^{\rm L}$ dają

$$p'+v\ R_h^{\rm L}\ z_n+v=z_{n+1}\ R_h^{\rm L}\ p'.$$

Stąd $p'\,R_\omega^{\rm L}\,p'+v$. Jeżeli jakikolwiek wyraz $z_n$ pasuje na poziomie $h$, to przez dodanie $v$ i przechodniość pasuje też $z_{n+1}$. Zbiór poprawnych indeksów jest więc dokładnie ogonem $[\mu(h),\infty)\cap\mathbb N$, gdzie $\mu(h)$ jest skończone i niemalejące względem $h$.

PA-selektor o wartościach na **tej** półprostej istnieje dokładnie wtedy, gdy $\mu(h)\le Ah+B$ dla pewnych stałych naturalnych $A,B$. Wystarczalność daje $z_{Ah+B}$. Dla konieczności indeks wybranego wyrazu ma graf PA: z dowolnej współrzędnej $v_i>0$ odzyskujemy go jednoznacznie przez liniowe równanie $z_i=b_i+nv_i$. Jest więc funkcją co najwyżej liniowo rosnącą, jak w D4.

**OPEN — brakujące oszacowanie.** K20 zapewnia pewną półprostą z ogonami na każdym ustalonym poziomie, lecz nie liniowe tempo $\mu(h)$. [Progi typów](progi-typow.md) dają jedynie $\mu(h)\le\max_{X\in\operatorname{supp}(v)}T_h(X)$: dla tego progu obcięcie $z_n$ jest stałe względem $n$, a dostatecznie odległy wyraz już pasuje. Gdy każdy rosnący typ ma wyłącznie siebie jako możliwy cichy typ potomny, $T_h(X)=h$ i selektor $b+hv$ działa. Ogólny wielomianowy lub wykładniczy próg wystarczający nie dowodzi nadliniowości minimalnego $\mu$. Złe tempo jednej półprostej nie wykluczyłoby innej, lepszej. D8 korzysta tylko z semiliniowości grafów PA i zstępowania poziomów; dodatkowe wnioski o $\mu$ korzystają z kongruencji i przechodniości aproksymant L.
