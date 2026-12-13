# Jeden ślad w gramatykach o dużym czasie wygranej

**Cel.** Sprawdzić, czy nierównoważność $((n+1)A,nA)$ w rodzinie $G_m$ wymaga reagowania na wybory Duplikatora. Rozpatrujemy zwykłą słabą bisymulację. Słowo $w$ jest słabym śladem, gdy jakaś skończona ścieżka silna ma po usunięciu etykiet cichych dokładnie słowo $w$. Poniżej wszystkie dolne granice dotyczą słów możliwych z dokładnie jednej strony. Przez kongruencję śladów względem dołożenia nieużywanego tokenu ta strona zawsze ma więcej początkowych $A$.

## Jawne słowo dla czterech typów

W $G_1$ typy to $A,B,C,D$. Cicho wolno skasować $A$ lub zamienić jeden wyższy token w $A$. Widoczne reguły to

$$
\begin{array}{c|l}
a & A\to C,\quad C\to2C,\quad D\to D+C\\
r & C\to B,\quad B\to2B\\
p & B\to2D\\
y & D\to B\\
b_X & X\to A\qquad (X\in\{B,C,D\}).
\end{array}
$$

**PROVED.** Dla $t_j=2^j-1$ i $n\ge1$ połóżmy

$$ W_n=\Big(\prod_{j=0}^{n-1}a\,p^{t_j}\,r\,y^{2t_j}\Big)\ a\,(b_B)^{t_n},$$

gdzie iloczyn oznacza konkatenację od lewej w rosnącym porządku $j$. Słowo jest śladem $(n+1)A$ i nie jest śladem $nA$. Ma długość $4\cdot2^n-3-n$. Jest to **dokładna minimalna długość** śladu odróżniającego te dwie konfiguracje.

**Dowód.** Piszemy $x\preceq z$, gdy $z$ może przejść cicho do $x$. W tej gramatyce jest to dokładnie warunek, by każda z liczności wyższych typów i łączna liczba wszystkich tokenów były w $x$ co najwyżej takie jak w $z$. Wystarczy zachować odpowiednią liczbę wyższych tokenów, a nadmiar zamienić w $A$ i ewentualnie skasować.

W fazie z $t$ tokenami $B$, bez $C,D$ i z co najmniej jednym $A$ powyższa ścieżka silna wydaje jeden $A$ na $C$, zamienia wszystkie $tB$ na $2tD$, następnie $C$ na $B$, a wreszcie $2tD$ na $2tB$. Kończy z $2t+1$ tokenami $B$ i pozostałymi $A$. Na każdym z tych kroków silny cel jest największym względem $\preceq$ spośród wszystkich słabych celów z tego źródła. Przy $a$ brak $C,D$ również po dowolnym cichym prefiksie, zatem pracować musi $A$. Przy $p$ źródłem jest $B$, przy $r$ nie ma już $B$, więc pracować musi $C$, a przy $y$ źródłem jest $D$. Ciche prefiksy tylko tracą wyższe tokeny i nie zwiększają liczby wszystkich tokenów. Użycie tej samej reguły bez takich strat i bez cichego sufiksu daje największy cel w opisanym porządku. Jeżeli po wcześniejszym prefiksie osiągnięto jakiś mniejszy stan, każdą jego dalszą realizację można odtworzyć z największego przez dodanie cichego prefiksu. Indukcja pokazuje więc, że wskazany stan pozostaje największym osiągalnym po *całym* prefiksie słowa.

Po $n$ fazach największe stany to $A+t_nB$ oraz $t_nB$. Z pierwszego da się wykonać $a$, zachować wszystkie $B$ i następnie wykonać prywatną literę $b_B$ dokładnie $t_n$ razy. Z drugiego do uzyskania $a$ trzeba cicho poświęcić przynajmniej jedno $B$ na $A$. Ani reguła $a$ z $A$, ani następujące prywatne odczyty i kroki ciche nie tworzą $B$. Nie można więc wykonać wszystkich odczytów. W razie braku $B$ atak $a$ w ogóle nie jest możliwy. Suma długości faz to $\sum_{j<n}(2+3t_j)$, a sufiks ma długość $1+t_n$. Daje to podany wzór. Poniżej dowodzimy minimalności od podstaw.

**PROVED — dolna granica dokładna.** W $G_1$ dla każdej dostępnej widocznej litery i każdego stanu istnieje największy słaby cel w porządku $\preceq$. Przy $a$ stosujemy regułę dodającą $C$, jeżeli $C$ lub $D$ jest obecne, a przy ich braku i dostępnym $A$ stosujemy $A\to C$. Jeśli pozostały jedynie $bB$, $b>0$, największym celem jest $(b-1)B+C$, po cichym przekształceniu jednej kopii $B$ do $A$. Przy $r$ dajemy pierwszeństwo $B\to2B$, a następnie $C\to B$. Pozostałe litery mają po jednym źródle wyższym i są dostępne dokładnie, gdy jest obecne. Każdy z tych przepisów daje maksimum, gdyż cicho nie można utworzyć żadnego wyższego typu, a przy $a$ z samych $B$ trzeba stracić co najmniej jednego $B$. W wierszach z dwiema dostępnymi regułami dodanie całej prawej strony bez zużycia tokenu dominuje zamianę tokenu na tę prawą stronę. Przepis oblicza deterministycznie największy osiągalny stan po dowolnym wykonalnym słowie.

Zaczynając od $(n+1)A,nA$, stany największe mają identyczne górne liczności i różnią się jednym $A$, aż słowo zażąda $a$ w chwili, gdy mniejsza strona ma wyłącznie $bB$ (dopuszczamy na razie $b=0$). Każda inna litera zależy wyłącznie od górnych typów, a przy $a$ i obecnym $C$ lub $D$ albo obustronnie obecnym $A$ wykonuje się po obu stronach tę samą regułę. Odróżniające słowo musi zatem zawierać ten pierwszy krytyczny krok. Do niego wszystkie reguły wybrane na zachłannej ścieżce są **silne**, bez cichych przygotowań.

Na drodze mniejszej strony od $nA$ do wspomnianego $bB$ oznaczmy $H=n-\#A$, a przez $M$ liczbę wyższych tokenów. Wielkość $M-H$ nie maleje. Przy wydaniu $A$ na $C$ zwiększają się obie liczby, a przy każdym prywatnym odczycie obie spadają o jeden. Wszystkie inne reguły zachowują $H$ i nie obniżają $M$. Nazwijmy wizytę *czystą*, jeśli nie ma $C,D$, nawet gdy jeszcze pozostały kopie $A$. Przy każdej czystej wizycie na poziomie $H\ge0$ zachodzi $M\ge2^H-1$. Na początku $H=0$. Między kolejnymi czystymi wizytami $H$ może wzrosnąć maksymalnie o jeden, bo tylko z czystego stanu może wystąpić płatne $a$. Przy spadku z $H$ do $H'\ge0$ tezę zachowuje monotoniczność $M-H$, gdyż $2^H-2^{H'}\ge H-H'$. Przy wzroście o jeden pierwszym ruchem było płatne $a$ i nie było odczytu prywatnego. Do usunięcia ostatniego nowo utworzonego $C$ konieczne jest więc $r$ z $C$ przy zerowym $B$. Aby wyczerpać $M$ początkowych $B$, musiało wystąpić co najmniej $M$ liter $p$. Każda z nich powiększyła liczbę wyższych tokenów o 1, podobnie jak otwierające $a$, a żadna reguła na tym odcinku jej nie zmniejszyła. Nowa czysta wizyta ma więc $M'\ge2M+1$. Powrót z ujemnego $H$ na $H'=0$ spełnia oszacowanie automatycznie. To kończy indukcję, także przy dowolnych pośrednich spadkach poziomu.

Przed krytycznym $a$ mamy zatem $b\ge 2^n-1>0$. Niech $P$ będzie liczbą liter $p$ w prefiksie prowadzącym do tej chwili. Dla $j=0,\ldots,n-1$ pierwszą czystą wizytę na poziomie $j+1$ poprzedza czysta wizyta na poziomie $j$. Na każdym z tych rozłącznych odcinków musi wystąpić co najmniej $2^j-1$ liter $p$ na mocy poprzedniego argumentu. Stąd $P\ge 2^n-1-n$.

Aby przeliczyć to na pełną długość $T$ tego prefiksu, oznaczmy $f$ liczbę bezpłatnych $a$ (z $C$ lub $D$), $h$ liczbę $r$ z $B$, a $g_B,g_C,g_D$ liczby odczytów prywatnych. Piszmy $g=g_B+g_C+g_D$. Liczba płatnych $a$ wynosi $n+g$, bo na końcu nie pozostało $A$. Z bilansu $C$ liczba $r$ z $C$ wynosi $n+g+f-g_C$, a z bilansu $D$ liczba liter $y$ wynosi $2P-g_D$. Po zsumowaniu wszystkich rodzajów kroków mamy
\[
T=2n+3P+2f+h+3g_B+2g_C+2g_D\ \ge\ 2n+3P.
\]
Po krytycznym $a$ największymi stanami są $bB+C$ i $(b-1)B+C$. Każdy słaby ślad długości co najwyżej $b-1$ z większego stanu jest również możliwy z mniejszego. W jego realizacji potomkowie co najwyżej $b-1$ początkowych tokenów wykonali jakiś widoczny krok, więc przynajmniej jeden z $b$ tokenów $B$ można wraz z całą jego wyłącznie cichą historią usunąć. Stąd odróżniający sufiks ma długość co najmniej $b$. Łącznie słowo ma długość co najmniej
\[
T+1+b\ \ge\ 2n+3(2^n-1-n)+1+(2^n-1)=4\cdot2^n-3-n.
\]
Słowo $W_n$ osiąga równość. ∎

## Ile bloków litery $a$ trzeba zapisać?

**PROVED.** W każdej $G_m$, dla każdego $n\ge1$, minimalna liczba maksymalnych niepustych bloków kolejnych $a$ w odróżniającym słowie dla $((n+1)A,nA)$ wynosi **dokładnie $n+1$**. Dotyczy słów bez ograniczenia ich długości i liczby bloków innych liter.

**Dowód dolnej granicy.** Używamy [oryginalnej tabeli reguł, §2](../examples/hierarchia.tex). Każdy wiersz oprócz prywatnego odczytu ma regułę podstawową $U\to v$ oraz opcjonalne reguły $Y\to Y+v$ dla $Y\in Z$. Wszystkie typy w $Z$ są wyższe i $v$ zawiera tylko typy wyższe. Cicho wyższy typ może wyłącznie przejść do $A$, a $A$ do zera. Porządek $\preceq$ nadal porównuje składowo liczności wyższych typów oraz łączną liczność.

Gdy jakiś typ z $Z$ jest obecny, zastosowanie reguły $Y\to Y+v$ bez kroków cichych daje największy słaby cel, gdyż zachowuje wszystkie stare tokeny i dodaje całe $v$. Gdy żaden nie jest obecny, żaden nie może dopiero powstać cicho. Jeśli $U$ jest obecne, największy słaby cel daje surowa reguła $U\to v$. Dla źródła wyższego $U$ wynika to z konieczności przepisania jednej kopii $U$ także po cichym prefiksie. Dla $U=A$ działa porównanie przez wyższe liczności i liczbę wszystkich tokenów jak w $G_1$. Prywatny odczyt ma największy cel z samej surowej reguły, jeśli źródło jest obecne. Reguła o wyższym źródle bez dostępnego źródła i bez aktywnego $Z$ jest niemożliwa także słabo.

Czytamy słowo z co najwyżej $n$ blokami $a$ zachłannie według tych reguł. Początkowo różnicą między stanami jest jedno $A$. Każda litera inna niż $a$ jest dostępna po obu stronach jednocześnie, gdy górne wektory są równe, a po jej realizacji różnica pozostaje jednym $A$. Takie litery nie zużywają dolnych tokenów, prywatne odczyty mogą nawet je dostarczyć. W każdym bloku $a$ najwyżej pierwsze $a$ może wymagać dolnego tokenu. Już jego cel zawiera $C$ należące do $Z$ dla $a$, a wszystkie następne $a$ zachowują $C$. Na początku bloku numer $i\le n$ mniejsza strona ma zatem co najmniej $n-i+1$ kopii $A$. Przy każdym prefiksie, dopóki słowo jest możliwe, oba zachłanne stany są największymi osiągalnymi i różnią się jednym $A$. Niepowodzenie na literze innej niż $a$ po jednej stronie wyklucza również realizację po drugiej. Dotyczy to także sufiksu bez $a$ po zużyciu ostatniego $A$. Oba źródła mają te same ślady tego rodzaju.

**Dowód osiągnięcia granicy.** Dla $G_1$ wystarcza $W_n$. W ogólnej $G_m$ zaczynamy każdą fazę od samych wyższych typów $B_i$ i dodatniego zapasu $A$ po stronie mniejszej. Wykonujemy podstawową regułę $a$ i następnie strategię silnych reguł z [§4 hierarchii](../examples/hierarchia.tex), wybierając najmniejszy dozwolony indeks przy dowolności wyboru. Przepis §4 na tej ścieżce zależy tylko od wspólnego górnego wektora. Na każdym z jego kroków zbiór aktywnych typów z $Z$ w wybranym wierszu jest pusty i surowa reguła jest legalna. Na każdym kroku między kolejnymi $a$ ściśle maleje leksykograficzna krotka $(\Phi_1,\ldots,\Phi_m)$ z §4. Dopóki jest jakiś $C,T_i,D_i$, przewidziany jest taki krok. Zatem po skończenie wielu krokach pozostają znowu same $B_i$. Wewnątrz fazy nie wydajemy żadnego dodatkowego $A$ i nie tworzymy $A$. Po pierwszym $a$ trzeba usunąć nowo utworzony $C$, więc każde dwie litery $a$ rozpoczynające kolejne fazy są rozdzielone inną literą. Największe słabe cele są dokładnie silnymi celami tych reguł, również we wnętrzu ostatniej fazy, gdy po mniejszej stronie nie pozostało już $A$.

Po $n$ fazach obie strony mają ten sam największy wyższy wektor $s$, złożony wyłącznie z $B_i$, a dolne zapasy wynoszą $1$ i $0$. Dopisujemy jeszcze jedno $a$, a po nim żądamy $s_{B_i}$ odczytów $b_{B_i}$ dla każdego $i$, w dowolnej ustalonej kolejności, **oraz odczytujemy wszystkie nowe kopie $B_i$ wytwarzane przez to ostatnie $a$**. Ściślej, liczbą żądanych odczytów typu $B_i$ jest $s_{B_i}+u_{B_i}$, gdzie $u=C+\sum_{i=2}^m B_i$ to prawa strona podstawowej reguły $a$. Większa strona zachowuje cały wektor $s$ i dostaje $u$. Mniejsza do samego wykonania $a$ musi poświęcić przynajmniej jedną kopię pewnego $B_i$, jeśli w ogóle może wykonać ruch. Nie może aktywować reguły wzmacniającej przez cichy prefiks. Na pozostałych literach powstają tylko dolne $A$, zatem nie może wykonać pełnej listy. To jest jedno z góry ustalone słowo mające $n+1$ bloków $a$. ∎

**PROVED — wszystkie konfiguracje.** W każdej $G_m$ równość słabych języków śladów jest identycznością i pokrywa się z pełną słabą bisymilarnością. Dla pary różnych stanów $(s,i),(t,j)$, gdzie wektory $s,t$ opisują liczności wyższych typów, a $i,j$ liczności $A$, minimalna liczba bloków $a$ w odróżniającym słowie wynosi

$$\begin{cases}0,&s\ne t,\\ 1+\min(i,j),&s=t.\end{cases}$$

Przy $s_X\ne t_X$ wystarczy prywatna litera $b_X$ użyta $1+\min(s_X,t_X)$ razy. Przy $s=t$, po zamianie stron załóżmy $i<j$. Przed pierwszą pełną fazą usuwamy z górnego wektora wszystkie $C,D_i,T_i$ według tej samej strategii §4. Te kroki nigdy nie używają $a$, kończą się przez spadek krotki $\Phi$ i nie zmieniają liczności $A$. Oba największe górne wektory są przez cały ten prefiks identyczne. Można więc wykonać $i$ pełnych faz, a następnie ostatnie $a$ i prywatne odczyty jak wyżej. Dotyczy to również $i=0$ i pustego wspólnego wektora. Dolna granica z dowodu o blokach korzysta wyłącznie z równości obu górnych wektorów na początku i z mniejszego zapasu $i$, więc obowiązuje bez zmian.

**PROVED — brak jednostajnego pierwotnie rekurencyjnego ograniczenia długości śladu.** Nie istnieje funkcja pierwotnie rekurencyjna rozmiaru gramatyki i sumy rozmiarów stanów ograniczająca długość najkrótszego odróżniającego śladu już w tej rodzinie z rozstrzygalną przez porównanie wektorów równością języków. Z istnienia takiej funkcji, zastosowanej do $((n+1)A,nA)$ dla wszystkich $m,n$, dostalibyśmy to samo ograniczenie na $h_{\mathrm L}^{G_m}$ na tych osiach. Jest to sprzeczne z dolną granicą z [§ „Jednostajna granica liczby rund”](../examples/hierarchia.tex).

**EMPIRICALLY SUPPORTED.** Niezależny od argumentu o największych celach [program](../experiments/slowo_hierarchii.py) wylicza kompletne zbiory osiągalne cicho oraz po kolejnych literach. Dla $n=1,2,3,4$ zaakceptowała wyłącznie większa strona, a długości świadków wyniosły odpowiednio $4,11,26,57$.

**Zakres.** Wynik nie zakłada decyzji o równoważności języków śladów dowolnych BPP. **OPEN.** Nie wynika z niego górna granica wymiaru rangi PA w ogólnej H10.
