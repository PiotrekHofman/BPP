# Ranga binarna dla jednej pary i jednej strategii

**PROVED.** Istnieje zwykła skończona gramatyka BPP, para początkowa i pozycyjna strategia PA $\sigma$ Spoilera, dla których zgodną ze strategią rangę można opisać automatem czytającym binarnie konfiguracje i wartości rangi. Minimalny wymiar takiej rangi leksykograficznej z tej pary wynosi trzy. Dla tej samej pary i tej samej $\sigma$ nie istnieje zgodna lokalna ranga PA w żadnym skończonym wymiarze. Wynik dotyczy S i L. Przy swobodnym wyborze ataku Spoiler może wygrać z tej pary w trzech rundach.

**Definicja.** Ustalamy podstawę $b\ge2$. Automat skończony czyta równolegle cyfry wszystkich współrzędnych wejścia i wyjścia w podstawie $b$, od najmniej znaczącej. Krótsze zapisy dopełniamy zerami do długości najdłuższego. Graf tak reprezentowanej funkcji nazywamy $b$-automatycznym. Definicja dopuszcza funkcje częściowe. Ranga zgodna z $\sigma$ z pary początkowej ma ją w dziedzinie, wybór $\sigma$ na dziedzinie jest legalny i każda odpowiedź prowadzi do pary w dziedzinie ze ściśle mniejszą wartością w porządku leksykograficznym na $\mathbb N^k$.

## Jedna para generująca wszystkie indeksy

Korzystamy z czterech typów $I,J,X,Y$. Każdy może cicho zniknąć. Prywatną etykietę $h$ mają $I\xrightarrow h0$ i $J\xrightarrow h0$. Wszystkie poniższe reguły mają etykietę $a$:

$$
I\to J,\qquad J\to I,\qquad X\to 3Y,\quad X\to0,
\qquad Y\to X,\qquad X\to X,\qquad Y\to Y.
$$

Wprowadzamy świeże typy $S,G,P,U$ i widoczne etykiety $s,c$. Dodajemy dokładnie reguły

$$
S\xrightarrow sP,\qquad G\xrightarrow{\tau}G+X,\qquad
G\xrightarrow sU,\qquad P\xrightarrow cP+X,\qquad
P\xrightarrow cI,\qquad U\xrightarrow cU .
$$

Para początkowa to $(S,G)$. Dziedzina $D$ ma trzy części.

1. Korzeń $(S,G)$.
2. Wszystkie $(P+xX,U+nX)$, gdzie $x,n\in\mathbb N$.
3. Wszystkie $(M+xX+yY,U+uX+vY)$, gdzie $M\in\{I,J\}$ oraz $x,y,u,v\in\mathbb N$.

Strategia wybiera wyłącznie lewy silny krok. W korzeniu gra $s$. Przy $P$ wybiera $P\xrightarrow cP+X$ dla $x<n$, a dla $x\ge n$ wybiera $P\xrightarrow cI$. Przy $I$ zamienia kolejne $Y$ na $X$, dopóki $y>0$. Gdy $y=0$, dla dodatniej parzystej liczby $x$ przechodzi do $J$, a w pozostałych przypadkach wybiera $h$. Przy $J$ i $x>0$ wybiera $X\xrightarrow a3Y$ dla parzystego $x$, a dla nieparzystego $x$ wybiera $X\xrightarrow a0$. Przy $J$ i $x=0$ przechodzi do $I$. Definicja ma graf PA. Jeśli potrzebna jest strategia poza $D$, można wybierać pierwszy legalny silny krok ustalonego uporządkowania stron i reguł. Przy braku silnego kroku w L można wybrać lewy pusty krok cichy.

Po $s$ wszystkie słabe odpowiedzi mają postać $U+nX$ dla dowolnego $n\ge0$. Przed $s$ typ $G$ może cicho generować, a $X$ może cicho znikać. Po $s$ typ $U$ nie ma żadnego ruchu cichego, a pozostałe $X$ wciąż mogą cicho znikać. W części 2 jedyną regułą $c$ po prawej jest pętla $U$. Każda słaba odpowiedź zmienia zatem $n$ na dowolne $n'\le n$. W części 3 po prawej nigdy nie powstanie $I$ ani $J$, a $U$ pozostaje. Wszystkie pary po dopasowanych ruchach należą więc do $D$, a na $h$ nie ma odpowiedzi. Jeśli w części 2 Duplikator zawsze zachowuje wszystkie $X$, to dla każdego $n$ z korzenia osiągalna jest para

$$
z_n=(I+nX,U+nX).
$$

## Weryfikowalna ranga w trzech współrzędnych

Niech $\beta(0)=0$, a dla $m>0$ niech $\beta(m)$ oznacza największą potęgę dwójki dzielącą $m$. Jej zapis binarny pozostawia tylko pierwszą jedynkę napotkaną w zapisie $m$ czytanym od najmniej znaczącej cyfry. Automat skończony sprawdza taki graf pojedynczym przejściem przez obie reprezentacje.

Rangę w korzeniu ustalamy na $(2,0,0)$. W części 2 przypisujemy $(1,0,\max(0,n-x))$. Gdy $x<n$, lewa liczba wzrasta o jeden i prawa nie może wzrosnąć, więc trzecia współrzędna maleje ściśle nawet przy cichym kasowaniu w odpowiedzi. Przy $x\ge n$ przechodzimy do części 3. Tam ranga ma postać $(0,\beta(w),d)$ z poniższej tabeli.

| Lewy znacznik | $w$ | $d$ |
|---|---|---|
| $I$ | $x+y$ | $y$ |
| $J$ | $y+3\lfloor x/2\rfloor$ | $4x+y+1$ |

W $I$ przejście $Y\to X$ zachowuje $w$ i zmniejsza $d$ o jeden. W $J$ oba kroki zużywające $X$ zachowują $w$. Przy parzystym $x$ wyraz $3\lfloor x/2\rfloor$ maleje o trzy, zaś $y$ wzrasta o trzy. Przy nieparzystym $x$ oba te wyrazy pozostają bez zmian. Wartość $d$ maleje odpowiednio o jeden lub cztery. Krok $J\to I$ przy $x=0$ zachowuje $w=y$ i zmienia $d$ z $y+1$ na $y$. Jedyny pozostały dopasowany krok to $I\to J$ przy $y=0$, $x=2t>0$. Zmienia on $w$ z $2t$ na $3t$, a $\beta(3t)=\beta(2t)/2$. Ranga maleje zatem po każdej odpowiedzi, niezależnie od ruchów prawych tokenów. Wszystkie operacje w tabeli poza $\beta$ mają graf PA, a ich złożenie z $\beta$ ma graf automatyczny w podstawie dwa.

**PROVED — sprawdzanie świadectwa.** Dla danej gramatyki, podstawy, wymiaru i automatu można sprawdzić, czy opisuje on poprawny lokalny certyfikat w S lub L. Dodawanie i porządek liczb są rozpoznawalne przez automaty czytające cyfry synchronicznie. Relacje automatyczne są efektywnie zamknięte na działania boolowskie i kwantyfikację pierwszego rzędu. Przy projekcji uwzględnia się dopełnienia zerami reprezentacji krótszych krotek. Otrzymujemy zatem automaty dla wszystkich formuł PA, w szczególności dla słabych kroków BPP. Sprawdzamy przynależność korzenia, funkcyjność, legalność ataku, domknięcie dziedziny i spadek po wszystkich odpowiedziach. Przy zadanej strategii o automatycznym grafie podstawiamy jej ruch. Przy swobodnym wyborze ruchu stosujemy kwantyfikatory „istnieje atak, po którym każda odpowiedź spełnia warunek”. W obu przypadkach zostaje zamknięte zdanie rozstrzygalne przez automat. [Bruyère, Hansel, Michaux i Villemaire, „Logic and p-recognizable sets of integers”](https://richmodels.epfl.ch/_media/bru.pdf) · [Hofman i Totzke, lemat 3.6 o krokach BPP](https://arxiv.org/pdf/1208.2751#page=6)

## Wykluczenie każdej zgodnej rangi PA z korzenia

Dla każdego $t\ge1$ Duplikator ma gałąź od $z_{2t}$ do $z_{3t}$ zgodną z $\sigma$. Na $I\to J$ odpowiada pętlą $X\to X$. Kopiuje każdą lewą regułę przerabiającą $X$, aż obie strony mają $3t$ kopii $Y$. Na $J\to I$ odpowiada pętlą $Y\to Y$ i kopiuje późniejszą zamianę wszystkich $Y$ na $X$. Token $U$ pozostaje bierny. Gałąź ma $2+5t$ dopasowanych rund. Wszystkie te ruchy można zagrać w obu wariantach.

Każda lokalna ranga zgodna z $\sigma$ z korzenia musi objąć wszystkie $z_n$ i spełniać $r(z_{3t})<_{\rm lex}r(z_{2t})$ dla każdego $t\ge1$. Dla rangi PA dowolnego ustalonego skończonego wymiaru każda współrzędna ograniczona do półprostej $z_n$ jest od pewnego miejsca afiniczna na klasach reszt modulo wspólnego okresu $M$. Na klasie zera modulo $M$ wszystkie te współczynniki kierunkowe są nieujemne, gdyż wartości są naturalne. Dla dostatecznie dużego $t$ podzielnego przez $M$ dostajemy $r(z_{2t})\le r(z_{3t})$ współrzędnymi. To sprzeczność. [Pełny lemat o skalowaniu oraz wcześniejsza konstrukcja bez wspólnego korzenia](../proof_attempts/ranga-na-wielokrotnosciach.md)

## Dlaczego dwa wymiary automatyczne nie wystarczą

**PROVED.** Dla ustalonej podstawy $b\ge2$ skalarna funkcja częściowa $f$ o synchronicznie $b$-automatycznym grafie spełnia $f(z)\le C(1+\|z\|_1)$ na swojej dziedzinie dla pewnej stałej $C$. Jeśli wynik miałby o więcej niż stałą zależną od liczby stanów automatu więcej cyfr niż wszystkie współrzędne wejścia, to w końcowym fragmencie przed najwyższą niezerową cyfrą wyniku na każdym torze wejściowym byłyby już zera. Powtórzenie pętli na tym fragmencie zachowałoby argument i dało zaakceptowany wynik o większej długości z niezerową najwyższą cyfrą. Sprzeczność z funkcyjnością. Stałe ograniczenie różnicy długości cyfr daje liniowe ograniczenie wartości. To samo stosuje się do każdej współrzędnej funkcji wektorowej przez projekcję.

Przypuśćmy, że z korzenia działa zgodna ranga $r$ do $\mathbb N^2$. Niech $K$ będzie jej pierwszą współrzędną w korzeniu. Wzdłuż każdej gałęzi od korzenia pierwsza współrzędna jest nierosnąca, zatem może spaść najwyżej $K$ razy. Na opisanych wyżej gałęziach kopiujących reguły łączny rozmiar konfiguracji rośnie w każdej rundzie o najwyżej cztery tokeny. Rozważmy dowolny odcinek takiej gałęzi, zaczynający się przy rozmiarze $s$, na którym pierwsza współrzędna pozostaje stała. Każda runda ściśle zmniejsza drugą, więc odcinek ma długość co najwyżej $C(1+s)$ i kończy przy rozmiarze co najwyżej $s+4C(1+s)$. Każdy oddzielający dwa odcinki krok spadku pierwszej współrzędnej dodaje najwyżej cztery tokeny. Po złożeniu najwyżej $K+1$ takich afinicznych ograniczeń dostajemy stałą $C'$ zależną od rangi i korzenia, dla której końcowy rozmiar jest co najwyżej $C'(1+s_0)$ przy początkowym rozmiarze $s_0$ gałęzi kopiującej.

Dla każdego $m\ge1$ zaczynamy taki odcinek w osiągalnym $z_{2^m}$ i kopiujemy $m$ kolejnych przejść między wyróżnionymi parami. Kolejne indeksy wynoszą $2^{m-j}3^j$ dla $0\le j\le m$, więc kończymy w $z_{3^m}$. Początkowy rozmiar wynosi $2\cdot 2^m+2$, a końcowy $2\cdot 3^m+2$. Przeczy to jednemu liniowemu ograniczeniu dla wszystkich $m$. Wykluczenie rangi dwuwymiarowej obejmuje także rangę jednowymiarową przez dołączenie stałej współrzędnej. Dolna granica działa w każdej ustalonej podstawie, a konstrukcja trójwymiarowa w podstawie dwa daje zapowiadaną dokładną wartość.

**Zakres i próba obejścia.** Z korzenia swobodny Spoiler może wykonać $s$, natychmiast wybrać $P\xrightarrow cI$ i zagrać $h$. Prawa strona po dowolnych odpowiedziach nie ma $h$. Osiągnięcie całej półprostej było obowiązkowe dla wskazanej $\sigma$. Pytanie o istnienie lokalnej rangi przy swobodnym wyborze strategii wymaga osobnego argumentu.

## Jawna wygrana poza rangami majoryzowanymi pierwotnie rekurencyjnie

**PROVED.** W konstrukcji K18 można wskazać jeden kod totalny $e$, dla którego strategia wygrywa z pojedynczej pary $z_e$ i ma zgodną rangę do $\mathbb N^2$, lecz dla żadnego skończonego $k$ nie ma zgodnej rangi do $\mathbb N^k$, której wszystkie współrzędne na jej dziedzinie są ograniczone przez funkcję pierwotnie rekurencyjną rozmiaru pozycji. Obejmuje to wszystkie rangi synchronicznie automatyczne we wszystkich podstawach. Przez rozmiar rozumiemy łączną liczbę tokenów na obu stronach. [Gramatyka i strategia K18](drzewo-strategii-pa.md)

**Ograniczenie długości.** Ustalmy niemalejącą funkcję pierwotnie rekurencyjną $f$ i stałą $c\in\mathbb N$. Każdy skończony odcinek, na którym rozmiar stanu w jednym kroku wzrasta o najwyżej $c$, a krotka leksykograficzna długości $k$ maleje ściśle i każda jej współrzędna jest ograniczona przez $f(\text{rozmiar})$, ma długość ograniczoną przez funkcję pierwotnie rekurencyjną $P_k(s)$ początkowego rozmiaru $s$. Wolno zastąpić dowolną zgłoszoną majorantę przez jej niemalejące maksimum na prefiksach. Dla $k=1$ bierzemy $P_1=f$. Przy przejściu od $k$ do $k+1$ na całym odcinku pierwsza współrzędna spada najwyżej $f(s)$ razy. Między spadkami stosujemy $P_k$ do pozostałych współrzędnych. Aby jednocześnie ograniczyć czas i rozmiar, zacznijmy licznik pomocniczy od $u=s$. Jeden odcinek ze stałą pierwszą współrzędną i następujący po nim ewentualny krok zajmuje co najwyżej $P_k(u)+1$ rund. Po nim zarówno czas od początku, jak i rozmiar pozostają ograniczone przez $u+(c+1)(P_k(u)+1)$. Iterujemy tę ostatnią funkcję $f(s)+1$ razy. Wynikiem jest niemalejąca pierwotnie rekurencyjna $P_{k+1}(s)$, bo dla ustalonego $k$ iteracja zachodzi przez rekursję pierwotną. Ograniczenie dotyczy tylko odcinka z założonym przyrostem rozmiaru i nie nakłada ograniczenia na wcześniejszy wybór $n$.

**Program.** Niech $A(i,i)$ będzie klasyczną diagonalą Ackermanna, która przewyższa ostatecznie każdą jednoargumentową funkcję pierwotnie rekurencyjną. Bierzemy kod programu $P_e(i)$, który oblicza $A(i,i)$ w liczniku, zmniejsza go po jednym aż do zera i dopiero wtedy kończy. Jest to skończony program licznikowy obliczający funkcję totalną. W K18 wybieramy interpreter krok po kroku, wykonujący co najmniej jedną lewą mikroinstrukcję $a$ na każdą symulowaną dekrementację. W szczególności nie wystarczyłoby tu jedynie zapewnienie, że interpreter daje tę samą odpowiedź. Po otwarciu Duplikator może wybrać $U+nD$. Rozmiar pary wynosi wtedy $s=n+c_e$ dla ustalonej stałej $c_e$. Kolejne $n$ emisji $b$, po obliczeniach dla argumentów $0,\ldots,n-1$, mają odpowiedź. Przed emisją dla argumentu $n$ następuje co najmniej $A(n,n)$ dopasowanych kroków $a$. Po otwarciu wszystkie te ruchy mają stałe ograniczenie przyrostu rozmiaru, bo po obu stronach wykonujemy pojedyncze silne reguły i po prawej nie ma już ruchów cichych. Zgodna ranga ograniczona przez $f$ dawałaby $A(n,n)\le P_k(n+c_e)$ przy każdym $n$, wbrew własności diagonali. [Dowód dominacji funkcji Ackermanna, twierdzenie 8.1.1](https://www.cs.cmu.edu/~cdm/resources/main-fund.pdf#page=253)

Abstrakcyjną rangę można w tym przykładzie podać wprost. W korzeniu przyjmujemy $(1,0)$. Po otwarciu każda osiągalna para ma jednoznaczny dalszy przebieg ustalonej strategii aż do braku odpowiedzi, bo na używanych etykietach prawa odpowiedź ma tylko jeden cel, o ile istnieje. Niech jego liczba pozostałych dopasowanych rund wynosi $d$. Ranga $(0,d)$ maleje na każdej rundzie z odpowiedzią. W tej rodzinie problemem jest więc wzrost wymaganych wartości nawet przy jawnie totalnym programie i skończonym dowodzie wygranej. Przy swobodnym wyborze Spoiler nadal ma jednorundowy atak $h$ z konstrukcji K18.
