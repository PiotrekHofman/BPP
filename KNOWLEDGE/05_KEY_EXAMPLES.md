# Przykłady rozgrywki

W zapisie reguł \(X\xrightarrow a u\mid v\) pionowa kreska oddziela dwie prawe strony z tą samą etykietą. Każdy przykład ma własny zestaw typów.

### 1. Jeden ruch, nieskończenie wiele odpowiedzi o tych samych śladach

**PROVED.** Weźmy \(T\xrightarrow{\tau}T+S,\ T\xrightarrow b0,\ S\xrightarrow hS,\ S\xrightarrow d S\mid0\). Po słabym \(b\) z \(T\) osiągamy każde \(nS\). Dla \(n\ge1\) pętle jednego \(S\) pozwalają wykonać każde słowo nad \(\{d,h\}\). Mimo równości całych języków śladów, dla \(1\le n<m\) Spoiler wygrywa z \((nS,mS)\). Z lewej usuwa wszystkie tokeny w \(n\) ruchach \(d\), potem z prawej wykonuje \(h\). Z dowolnego \(pT+nS\) minimalny koszt wyłączenia \(h\) wynosi dokładnie \(n\), gdy wolno używać \(b\) za zero i \(d\) za jeden. Po ustaleniu kosztu odpowiedzi znamy liczbę \(S\), a liczba \(T\) jest ograniczona przez źródło ruchu. [Dowód dla całej gramatyki](../WORKSPACE/counterexamples/slady-i-koszt.md)

### 2. Ile ruchów trzeba wykonać przed odczytem licznika?

**PROVED.** Reguły to \(C\xrightarrow a0,\ C\xrightarrow{\tau}0,\ T\xrightarrow{\tau}T+C,\ T\xrightarrow bY,\ Y\xrightarrow e0,\ Y\xrightarrow{\tau}H,\ H\xrightarrow{\tau}H+C\). Po słabym \(b\) z \(T+(k-1)Y\) osiągamy każde \(kY+nC\), dla \(k\ge1\). Dopóki pozostaje choć jeden \(Y\), może przejść do \(H\) i zapewnić dowolnie wiele odczytów \(a\). Po \(e^k\) wszystkie \(Y\) zostały zużyte i maksymalna liczba kolejnych \(a\) wynosi \(n\). Na całej gramatyce wystarcza para pomiarów obejmująca maksymalną długość ciągu \(e\) oraz supremum liczby \(a\) po takim ciągu. Każda skończona lista pomiarów „po ustalonym słowie \(w\) policz kolejne \(\ell\)” pozostawia w jednym włóknie nieskończenie wiele klas odpowiedzi względem wzajemnej cichej osiągalności. Wybiera się \(k\) większe niż długość każdego z ustalonych prefiksów. [Dowód z kwantyfikacją po listach pomiarów](../WORKSPACE/lemmas/obserwacje.md)

### 3. Jedna gramatyka o dokładnym progu \(\omega\cdot2\)

**PROVED.** Niech \(C\xrightarrow a0,\ C\xrightarrow{\tau}0,\ H\xrightarrow{\tau}H+C\mid0,\ Y\xrightarrow{\tau}Y+C,\ Y\xrightarrow b0\). W grze L para \((H+mY,mY)\), dla \(m\ge1\), po raz pierwszy wypada na poziomie \(\omega+m\). Przy \(m=1\) po lewym \(b\) do \(H\) prawa strona może zaoferować dowolne skończone \(iC\). Każdy ustalony horyzont \(k\) wytrzyma odpowiedź z \(i\ge k\), lecz dla każdego wybranego \(i\) wystarcza potem \(i+1\) ataków \(a\). Przy \(m>1\) ruch \(b\) usuwa po jednym \(Y\) i odtwarza poprzedni przypadek. Kres pierwszych poziomów porażki wynosi \(\omega\cdot2\), a kryterium skończonych odpowiedzi daje tę samą granicę z góry. [Dowód indukcyjny i granica górna](../WORKSPACE/examples/obserwowalne.tex)

### 4. Kiedy wspólne sterowanie może ukryć dodatkową rezerwację?

**PROVED.** Niech \(S\xrightarrow hS,\ S\xrightarrow dS\mid0,\ C\xrightarrow hC,\ C\xrightarrow dC\mid S,\ K\xrightarrow hK,\ K\xrightarrow z0\). Wyłączenie \(h\) przy \(d\) za jeden i \(z\) za zero kosztuje odpowiednio \(1,2,0\) z \(S,C,K\). Dla \(N\ge2\) pozycje \(K+NS\) i \(K+S+(N-1)C\) mają koszty \(N\) i \(2N-1\). Ogólnie, gdy \(\kappa(K)\) i \(\kappa(S)\) są skończone, bisymilarność tych pozycji wymusza \(\kappa(S)=\kappa(C)\) przez odjęcie wspólnych składników. Dla \(K=0\) weźmy dla porównania reguły \(S\xrightarrow h S,\ S\xrightarrow d S,\ C\xrightarrow h C,\ C\xrightarrow d0\). Wtedy \(2S\approx S+C\), choć wyłączenie \(h\) z \(S\) jest niemożliwe, a z \(C\) kosztuje jeden. [Dowody i założenia skracania](../WORKSPACE/proof_attempts/rezerwacje.md)

### 5. Jedna strategia na całej półprostej skończonych pozycji

**PROVED.** Dla \(A\xrightarrow a0,\ A\xrightarrow{\tau}B\mid0,\ B\xrightarrow b0,\ B\xrightarrow{\tau}0\) rozważmy \((nA+B,nA)\). W grze S Spoiler gra z lewej \(b\), potem kolejne \(a\). Pierwsza odpowiedź kosztuje prawą stronę co najmniej jedno \(A\). Strategia jest optymalna dla każdego \(n\) i wymaga w najgorszym przypadku \(n+1\) rund. W pomocniczej kompaktyfikacji cicha odpowiedź może zachować liczność \(\omega\) albo obniżyć ją do dowolnej skończonej. W pozycji \((\omega A+B,\omega A)\) utworzenie \(B\) po prawej może zachować \(\omega A\). Obie strony są wzajemnie cicho osiągalne, więc Duplikator wygrywa przeciw każdej strategii. [Dowód i wariant z naprzemienną stroną pierwszego ataku](../WORKSPACE/examples/strategie-graniczne.tex)

### 6. Wykładniczo wiele rund na osi

**PROVED.** Istnieje czterotypowa gramatyka, w której z \(((n+1)A,nA)\) optymalna liczba rund w S i L wynosi \(\Theta(2^n)\). Podczas zgodnej gry pełna faza zużywa jednostkę \(A\) i przekształca \(j\) tokenów pomocniczych \(B\) w \(2j+1\). W dolnym oszacowaniu wobec każdej strategii wygrywającej Spoilera Duplikator potrafi wymusić co najmniej \(2^{n-1}-1\) takich tokenów przed wyczerpaniem mniejszego zapasu dla \(n\ge1\). Każda cicha reguła obniża typ, więc słabe odpowiedzi z ustalonej pozycji tworzą zbiór skończony. Globalna ranga naturalna istnieje. Ograniczenie liniowe na wzrost funkcji presburgerowskiej wyklucza jeden skalarny certyfikat presburgerowski obejmujący nieskończenie wiele par z tej osi. [Reguły, strategia i oszacowanie dla wszystkich ataków](../WORKSPACE/examples/hierarchia.tex)

**PROVED.** Na tej wykładniczej półprostej K14 nie obejmuje żadnego dodatniego indeksu. Po pominięciu litery $a$ dolny token $A$ ma tylko ciche kasowanie. Przy zachowaniu $a$ obie strony mogą wytworzyć $C$ i bez końca dopasowywać ruchy $a$ zwiększające oznakowania. W całej rodzinie gramatyk tej hierarchii K14 wykrywa natomiast każdą różnicę w liczności któregokolwiek wyższego typu dzięki jego prywatnej etykiecie. [Dokładna dziedzina K14 na hierarchii](../WORKSPACE/lemmas/ranga-na-terminujacym-produkcie.md)

**PROVED.** W czterotypowym przypadku $G_1$ najkrótszy słaby ślad odróżniający $(n+1)A$ od $nA$ ma dokładnie $4\cdot2^n-3-n$ widocznych liter dla $n\ge1$. Można zatem wykonać właściwe słowo z jednej strony bez dostosowywania go do odpowiedzi. Minimalność słowa wymaga odrębnego argumentu zliczającego przepisywane tokeny. [Konstrukcja i dowód dokładnej długości](../WORKSPACE/lemmas/baza-i-ranga-005.md)

### 7. Parzystość rozstrzyga o odpowiedzi na jeden silny atak

**PROVED.** Weźmy \(G\xrightarrow g0,\ X\xrightarrow{\tau}2Y\mid 2Z,\ Y\xrightarrow a0,\ Z\xrightarrow b0\) oraz ciche kasowanie \(G,Y,Z\). W parze \((G+nY+nZ,G+nX)\) po lewym silnym \(g\) do \(nY+nZ\) Duplikator może odpowiedzieć do stanu bisymilarnego dokładnie dla parzystych \(n\). Wtedy połowa kopii \(X\) daje \(2Y\), a połowa \(2Z\). Dla nieparzystych \(n\ge3\) odpowiedź do \((n-1)Y+(n+1)Z\) jest optymalna i wymaga od Spoilera dokładnie \(n\) dalszych rund w L.

**PROVED.** W całej grze L Spoiler wygrywa w dokładnie trzech rundach dla każdego \(n\ge2\). Zaczyna prawym słabym \(g\) do jednej \(X\). Po lewej zostają tylko kolory \(Y,Z\). Gdy któregoś brakuje, \(X\) może wykonać jego etykietę. Gdy oba zostały, lewa strona potrafi wykonać \(ab\), a \(X\) musi wybrać jeden kolor. [Dowód obu ograniczeń i wariant dla dowolnego zbioru reszt](../WORKSPACE/examples/otwarcie-i-reszty.md)

**PROVED.** Jeśli lewy stan zawiera tylko \(G,Y,Z\), to przy \(i\) lewych \(Y\), \(x\) prawych \(X\) i \(y\) prawych \(Y\) dziedzina \(2x+y>i\) ma w obu grach skalarną rangę PA \(2i+\mathbf{1}_{y=0}\). W początkowej parze dla \(n\ge1\) optymalny czas w S rośnie liniowo i wynosi od \(n+1\) do \(n+1+\lceil(n+1)/2\rceil\) rund włącznie. [Strategie obu graczy i spadek rangi](../WORKSPACE/examples/otwarcie-i-reszty.md)

### 8. Półprosta poza testem produktu ma globalną rangę skalarną

**PROVED.** Weźmy $A\xrightarrow a0$, $X\xrightarrow a2X$ i ciche kasowanie obu typów. Z pary $z_n=(A+nX,nX)$ dla $n\ge1$ liczba rund do wygranej wynosi dokładnie $n+2$ w S oraz $3$ w L. Spoiler kasuje lewe kopie $X$, zachowując $A$. Jeśli prawa strona zachowała choć jedno $X$, może wykonać dwa kolejne $a$, a samotne $A$ tylko jedno. Przy pustej prawej stronie wystarcza lewe $a$. Dopóki obie strony mają $X$, produkt może w nieskończoność dopasowywać ruchy $a$ tworzące nowe kopie. Przez każde $h<n$ rund silnej gry Duplikator może utrzymać co najmniej jedno $X$ na obu stronach, więc stała liczba rund wstępnych do obszaru K14 nie obejmie całej półprostej. Mimo to cała gramatyka ma skalarną rangę PA, a na $z_n$ jej wartość wynosi $n+1$. [Wzór dla wszystkich konfiguracji i dowód optymalności](../WORKSPACE/lemmas/ranga-na-terminujacym-produkcie.md)

### 9. Przeniesienie ruchu z indeksów nieparzystych na całą półprostą

**PROVED.** W przykładzie K15 po otwarciu z $z_3=(A+3B,3B)$ Duplikator może wymusić powrót co najmniej do indeksu $8$. Na najkrótszym co do indeksu powrocie pozostają do przetworzenia dwie kopie $B$. Zużycie jednej wymaga zamiany całego zapasu $P$ w pary $D$, a zakończenie tej operacji dodaje jeszcze jedno $D$. Wielkość zapasu rośnie z $1$ do $3$, następnie do $7$. Zamiana wszystkich siedmiu jednostek i jednego znacznika na $B$ daje dokładnie $z_8=(A+8B,8B)$. W tym miejscu Spoiler może zmienić otwarcie i wygrać. Gdy ponawia tę regułę przy każdej wizycie, Duplikator może rozgrywać kolejne powroty w nieskończoność lub wcześniej doprowadzić do równości stron. Jeśli wyjątki od tej reguły są dozwolone dokładnie przy potęgach dwójki, Spoiler może wygrać wszędzie. Każdy zgodny certyfikat PA obejmuje wtedy skończenie wiele indeksów, bo wśród potęg dwójki nie ma nieskończonego postępu arytmetycznego. [Tabela gramatyki i dowód dla dowolnego indeksu](../WORKSPACE/examples/wymuszony-powrot-wykladniczy.md)

### 10. Czas zatrzymania programu odczytany na półprostej

**PROVED.** Weźmy program wykonujący jedną instrukcję zwiększenia licznika i zatrzymujący się. Maszyna pomocnicza w każdym cyklu próbuje przejść od pojemności $m$ do $m+1$. Musi w tym celu wiernie wykonać pierwsze $m$ instrukcji programu. Uda się to dla $m=0$ i $m=1$. Z pojemności $2$ można już tylko pozostać przy co najwyżej dwóch jednostkach. W przetłumaczonej gramatyce pary $z_0,z_1,z_2$ są nierównoważne, a $z_3,z_4,\ldots$ są bisymilarne. W ogólności po zatrzymaniu po $H$ instrukcjach pierwsza bisymilarność zachodzi przy $H+2$. Dla programu bez końca każdy indeks daje wygraną Spoilera. Program, który na własnym kodzie szuka rangi obejmującej nieskończenie wiele indeksów, daje w ten sposób jedną gramatykę bez takiej rangi. [Reguły maszyn i konstrukcja gramatyki](../WORKSPACE/examples/gramatyka-diagonalna-006.md)

### 11. Dwie litery na jednej półprostej

**K22 · PROVED.** Program na zmianę zwiększa pierwszy licznik i przenosi go jednostka po jednostce do drugiego, po czym robi to samo z zamienionymi rolami. Każde takie przeniesienie trwa dłużej od poprzedniego. W gramatyce z jednym korzeniem poprawna litera przy przejściu od zapotrzebowania $n$ do $n-1$ oznacza kolor instrukcji programu po $n-1$ krokach. Na obronie wybierającej $n$ w tym miejscu jest po obu stronach dokładnie po $n$ tokenów licznika i po $n$ tokenów bufora. Żadna formuła PA nie wybierze poprawnej litery dla każdego $n$. Plik reguł zawiera 113 typów i 9055 zwykłych produkcji. [Wszystkie reguły](<../EXAMPLES/Brak presburgerowskiej strategii Spoilera.bpp>) · [Dowód](../WORKSPACE/lemmas/jedna-para-bez-strategii-pa.md) · [Generator tabeli](../WORKSPACE/experiments/gramatyka_bez_strategii_pa.py)

### 12. Parzystość wymuszona na wygrywającym Duplikatorze

**K24 · PROVED — cały przykład.** Reguły są następujące:

$$
\begin{array}{lll}
B\xrightarrow b0,&B\xrightarrow\tau0,&
C\xrightarrow c0,\quad C\xrightarrow\tau0,\\
D\xrightarrow bC,&D\xrightarrow cB,&D\xrightarrow\tau B\mid C,\\
X\xrightarrow\tau2B\mid2C,&
P\xrightarrow\tau2B\mid(B+C),&
Q\xrightarrow\tau2B\mid D,\\
Z\xrightarrow\tau Z+X\mid0.&&
\end{array}
$$

Typ $D$ zachowuje się silnie jak $B+C$, a $P$ jak $Q$. Addytywne podstawienie $h(D)=B+C$, $h(Q)=P$, z pozostałymi typami bez zmian, sprawia, że równość $h(p)=h(q)$ jest silną bisymulacją. Zatem Duplikator wygrywa z $(Z+P,Z+Q)$.

W L Spoiler najpierw przechodzi cicho z lewej do $nX+P$. Jedyna bisymilarna odpowiedź to $nX+Q$. Następnie atakuje do $(n+1)B+(n+1)C$. Dla parzystego $n$ rozwija $P$ do $B+C$, dla nieparzystego do $2B$, a kopie $X$ odpowiednio dzieli między kolory. Jedyną wygrywającą odpowiedzią jest

$$
\begin{cases}
nB+nC+D,&n\text{ parzyste},\\
(n+1)B+(n+1)C,&n\text{ nieparzyste}.
\end{cases}
$$

Maksymalne długości śladów $b^*$, $c^*$ oraz wszystkich śladów widocznych wymuszają obie odpowiedzi. W drugiej rundzie trzeba zachować całą pojemność $2n+2$, więc nie wolno nic skasować. Pozostawienie $D$ dostarcza po jednej jednostce każdego koloru; rozwinięcie $Q$ do $2B$ daje obie liczności parzyste. Dla $n=0$ odpowiedzią jest $D$.

Wszystkie argumenty grafu, łącznie z testowanym końcem $nB+nC+D$, są afiniczne w $n$, ale przynależność do grafu musi rozpoznawać parzystość. Wyklucza to fragment liniowy bez kwantyfikatorów i kongruencji. W S wystarczy natomiast pierwsza legalna silna reguła odpowiedzi zachowująca równość obrazów przez $h$. Jej wybór ma taki liniowy graf i wygrywa na jądrze $h$, w tym z podanego korzenia; nie twierdzimy, że obejmuje całą słabą bisymilarność. [Pełny dowód jedyności i obu stron gry](../WORKSPACE/lemmas/strategie-duplikatora-pa.md)
