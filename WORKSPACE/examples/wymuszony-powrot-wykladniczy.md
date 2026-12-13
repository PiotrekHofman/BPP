# Jeden pierwszy ruch wymusza dokładny powrót na wykładniczo odległą część półprostej

**Cel.** Zbadać lukę po wyczerpaniu typu w K12, w zwykłej słabej bisymulacji skończonych konfiguracji. W grze S Spoiler wykonuje krok silny z wybranej strony, Duplikator odpowiada słabo. Wliczamy do powrotów tylko pozycje między rundami, po otwarciu.

## Gramatyka i kwantyfikatory

Typy to $A,B,C,T,P,D$. Każdy typ górny, czyli każdy $H\ne A$, ma dwie reguły $H\xrightarrow\tau A$, $H\xrightarrow{b_H}A$ z osobną widoczną literą $b_H$. Ponadto $A\xrightarrow\tau0$. Poniżej każdy wiersz oznacza bazową regułę $U\xrightarrow\ell w$ i po jednej regule $Y\xrightarrow\ell Y+w$ dla każdego $Y$ z ostatniej kolumny. Są to zwykłe reguły BPP, dostępne niezależnie od innych tokenów. Wszystkie widoczne etykiety różnych wierszy i etykiety prywatne są różne.

| Etykieta | Reguła bazowa | Typy $Y$ |
|---|---|---|
| $a$ | $A\to C+P$ | $C,T,P,D$ |
| $x$ | $B\to T$ | $T,D$ |
| $y$ | $T\to D$ | $P$ |
| $p$ | $P\to 2D$ | brak |
| $r$ | $D\to P$ | brak |
| $f$ | $C\to B$ | $B,T$ |
| $g$ | $P\to B$ | $C$ |

Gramatyka spełnia H10. Piszmy $z_n=(A+nB,nB)$, a przez $z_j+u$ oznaczajmy dodanie tej samej konfiguracji $u$ po obu stronach.

**PROVED.** Dla każdego $n\ge1$ lewy silny atak $b_B$ z $z_n$ jest wygrywającym otwarciem. Duplikator ma jednak odpowiedź i dalszą strategię, które przeciw **każdej wygrywającej** kontynuacji Spoilera wymuszają późniejszą pozycję dokładnie $z_j$, z $j\ge 2^n$. Istnieje po tym samym otwarciu wygrywająca strategia Spoilera, która w żadnej gałęzi nie odwiedzi $z_j+u$ z $j>2^n$. W konwencji zakazującej indeksów od progu $t$ włącznie najmniejszy budżet tego otwarcia wynosi zatem $2^n+1$. Na tej samej półprostej inny ustalony atak, lewe $a$, wygrywa bez żadnego powrotu do $z_j+u$, nawet dla $j=0$. Obie tezy zachodzą również przy dowolnych słabych atakach Spoilera po wskazanym silnym otwarciu (L).

## Strategia Duplikatora i dolna granica

Duplikator kopiuje pierwszy ruch, uzyskując $(2A+(n-1)B,A+(n-1)B)$. Utrzymuje identyczny wektor górnych typów $s$ po obu stronach oraz dolne liczności $l+1,l$, po lewej i prawej. Alternatywą jest uzyskanie dwóch identycznych konfiguracji, co wygrywa dla Duplikatora. Nazywamy $s$ czystym, jeśli zawiera wyłącznie $B$, także gdy jest pusty. Do chwili wizyty w czystej pozycji z $l=0$ stosujemy następujące odpowiedzi.

- Na każdy prawy atak lewa strona najpierw cicho kasuje dodatkowe $A$ i dokładnie kopiuje ruch. Po lewym skasowaniu $A$ wystarcza postój. Te warianty dają równość.
- Na lewe bazowe $a$ przy nieczystym $s$ odpowiadamy z obecnego $Y$ ostatniej kolumny, dodając $C+P$ bez zużywania $A$. Daje to równość. Przy czystym $s$ i $l>0$ kopiujemy bazowe $a$, co zmniejsza $l$ o jeden.
- Po lewej bazowej regule górnej, gdy obecne jest jakieś $Y$ ostatniej kolumny tego wiersza, odpowiadamy z $Y$, a zachowaną kopię bazowego źródła $U$ zamieniamy cicho w $A$. Powstają identyczne konfiguracje. Każdy pozostały lewy ruch na górnym typie kopiujemy dokładnie, w tym ruch z $Y$ dodający prawą stronę, ruch prywatny i ruch cichy.

Przeciw strategii wygrywającej Spoilera żadna gałąź tych odpowiedzi nie może dać równości ani trwać nieskończenie. Wszystkie wymienione odpowiedzi są legalne, toteż nastąpi pierwsza czysta pozycja z $l=0$. Na gałęzi do niej $l$ spada tylko przez bazowe $a$ z czystej pozycji. Liczba $|s|+l$ nigdy nie maleje. Zamiana górnego tokenu w $A$ zachowuje tę liczbę, a baza $a$ dodaje dwa górne za jedno dolne. W pozostałych kopiowanych ruchach górnych prawa strona zawiera co najmniej jeden górny token.

Weźmy ostatnie przed tą wizytą bazowe $a$ obniżające $l$ z 1 do 0. Jego źródło ma górę $bB$, gdzie $b+1\ge n$ przez poprzedni niezmiennik. Od jego celu do badanej wizyty cały czas $l=0$, bo ponowne podniesienie wymagałoby później kolejnego zejścia z 1 do 0. Nie odbywa się tu więc żadna zamiana górnego tokenu w $A$. Wskutek odpowiedzi wyrównujących bazową regułę górną można wykonać na tej gałęzi tylko przy braku wszystkich $Y$ z jej wiersza. Reguła z samego $Y$ jedynie dodaje tokeny.

Bezpośrednio po $a$ góra wynosi $bB+C+P$. Do następnej czystej pozycji trzeba zastosować po raz pierwszy bazowe $f$ usuwające $C$. Do tego momentu zawsze jest $C$, więc niemożliwe jest bazowe $g$. Niech $W=\#P+\#D$. Zaczyna się od jedynki i przed pierwszym bazowym $f$ nie maleje. Bazowe $f$ wymaga $B=T=0$. Aby zużyć początkowe $b$ kopii $B$, potrzeba co najmniej $b$ bazowych kroków $x$. Każdy z nich zaczyna się przy $T=D=0$ i tworzy $T$. Zanim nastąpi następny bazowy $x$ lub pierwsze bazowe $f$, potrzeba bazowego $y$ usuwającego $T$, możliwego dopiero przy $P=0$. Jeżeli na początku takiego odcinka $W=w$, to na jego początku jest $w$ kopii $P$. Każdą musi przed $y$ zużyć bazowe $p$, gdyż $g$ pozostaje zablokowane w opisanej grze. Każde $p$ zwiększa $W$ o jeden, a samo $y$ o jeszcze jeden. Kończymy odcinek z $W\ge 2w+1$. Przed pierwszym bazowym $f$ mamy więc $W\ge 2^{b+1}-1$ oraz przynajmniej jedno $C$. Od tej chwili do czystej wizyty $l=0$ i $|s|$ nie maleje. Na końcu jest wyłącznie $jB$, zatem

$$j\ge 2^{b+1}\ge 2^n.$$

Dolne liczności są tam dokładnie $1,0$. Uzyskany punkt to rzeczywiste $z_j$, bez dodatkowego kontekstu. W szczególności podczas obliczenia $B$ całkowicie znika przed odbudową.

**Rozszerzenie dolnej granicy na L.** Dla liczby dolnych tokenów $l$ i wspólnej góry $s$ rozważmy odpowiedzi na lewy słaby atak o danej etykiecie. Jesteśmy przed czystą pozycją z $l=0$. W wierszu widocznym z obecnym $Y$ z ostatniej kolumny największa osiągalna góra to $m=s+w$, przyrost łącznej liczby tokenów wynosi $e=|w|$. Przy braku takiego $Y$ dla bazowej reguły górnej mamy $m=s-U+w$, $e=|w|-1$. Dla bazowego $a$ przy czystym $s$ mamy $l>0$, $m=s+C+P$, $e=1$. Dla kroku cichego przyjmujemy $m=s,e=0$, a dla legalnego prywatnego $b_H$ mamy $m=s-H,e=0$. Nieobecny górny typ nie może się pojawić w cichym prefiksie. W każdym legalnym przypadku podana maksymalna góra jest osiągalna z mniejszej strony jednym wskazanym krokiem (lub postojem). Wszystkie słabe realizacje z większej strony mają górę $t\le m$ składowo i przyrost całkowitej liczby tokenów najwyżej $e$. Dla każdego $t\le m$ mniejsza strona może z maksymalnego celu zamienić $m-t$ w dolne tokeny i skasować dowolnie wiele $A$. Dostaje więc cały przedział od zera do $l+\delta$, gdzie $\delta=|s|-|t|+e$.

Na atak do $(t,z)$ odpowiadamy zatem do $(t,\min(z,l+\delta))$, pisząc stan jako (góra, dół). Jeśli nie ma równości, to zostaje różnica jednego $A$, $l'=l+\delta$, a $|t|+l'=|s|+l+e\ge |s|+l$. Prawy słaby atak nadal można dokładnie skopiować po skasowaniu dodatkowego lewego $A$. Spadek $l$ jest możliwy tylko przez czyste $a$ do maksymalnej góry, i tylko o jeden. Na rozpatrywanym wyżej odcinku od jego celu do pierwszej czystej góry z $l=0$ każde źródło jest nieczyste. Dlatego $\delta=0$ wymusza dokładnie $t=m$ dla reguły górnej lub z ostatniej kolumny, postój dla ruchu cichego i wyklucza prywatny odczyt. W następstwie cała analiza $x,p,y,f$ i liczby $W$ dotyczy pozycji **między rundami L**. Nie wystarczy tu sam fakt, że słaby atak można rozwinąć na kroki silne.

## Osiągalność granicy i dobre otwarcie

Jeżeli górne wektory różnią się na $H$, Spoiler może powtarzać prywatne $b_H$ ze strony o większej liczności $H$. Każda odpowiedź zużywa co najmniej jedną kopię $H$ na stronie mniej licznej, bo ciche reguły nie tworzą górnych typów. Różnica na wybranej współrzędnej utrzymuje się aż do wygranej. Żadna taka para nie ma postaci $z_j+u$.

Po lewym $b_B$, o ile górne liczności są zgodne, po prawej jest $0$ lub $1$ dolnych $A$, a po lewej $2$. Spoiler gra z lewej bazowe $a$. Przy czystym sterowaniu odpowiedź z identycznym górnym celem musi zużyć jedno dolne $A$. Zamiana $B$ w $A$ przed tym krokiem pozbawiłaby odpowiedź jednego górnego $B$. Zgodna odpowiedź pozostawia zatem dolne liczby $1,0$. Oznaczmy $b=n-1$. Z góry $bB+C+P$ Spoiler realizuje kolejne operacje na lewym stanie, a przy pierwszej różnicy górnej stosuje opisany prywatny odczyt.

1. Dla każdej z $b$ kopii $B$ wykonuje $x$. Mając teraz $T$ i $w$ kopii $P$, gra $p^w$, potem $y$, potem $r^{2w+1}$. Pozostaje $2w+1$ kopii $P$, bez $T,D$ i z jednym $B$ mniej.
2. Po ostatnim obrocie (lub od razu przy $b=0$) gra $f$, potem powtarza $g$ dla wszystkich $2^{b+1}-1$ kopii $P$. Otrzymuje dokładnie $2^{b+1}B$.
3. Gra bazowe $a$. Po prawej nie ma dolnego $A$, więc każda odpowiedź albo jest niemożliwa, albo musi cicho poświęcić $B$, dając różnicę górnych współrzędnych.

W każdym zaplanowanym kroku wszystkie typy ostatniej kolumny są nieobecne. Cichy prefiks nie może ich utworzyć. Aby dorównać górnemu celowi, prawa strona musi wybrać tę samą bazową regułę i nie może cicho stracić żadnego górnego tokenu. Dowolny cichy ruch na dolnych tokenach nie zwiększa ich liczby. Dlatego ciąg obejmuje wszystkie odpowiedzi, niezależnie od wyboru Duplikatora. W trakcie zgodnej gry lewa liczba $B$ nigdy nie przekracza $2^n$. To daje żądaną górną granicę budżetu. Z początkowego $z_n$ bezpośrednie lewe $a$ działa dokładnie jak w kroku 3, zatem ma budżet zero.

**PROVED — czas po wyborze otwarcia.** W S optymalna gra z $z_n$ trwa dokładnie $n+1$ rund. Po lewym $a$ prawa strona traci przynajmniej jedno $B$, więc wystarcza najwyżej $n$ dalszych prywatnych odczytów $b_B$. Dla dolnej granicy stosujemy fakt, że jeśli $B$ może cicho przejść do $A$, to Duplikator z $(u+kB+A,u+kB)$ przeżywa co najmniej $k$ silnych ataków. Przy ruchu w części wspólnej kopiuje go, zachowując $k-1$ kopii $B$ w rezerwie. Przy ruchu z nadmiarowego $A$ realizuje go z jednej swojej kopii $B$ po cichym przejściu do $A$. Teraz dodatkową jednostką jest $B$, który również cicho dochodzi do siebie, i dowód indukcyjny powtarza się z tą jednostką. Argument obejmuje obie orientacje. Po narzuconym lewym $b_B$ czas wygranej wynosi $\Theta(2^n)$. Dolną granicę daje ilość koniecznych przyrostów $B$. W górnym protokole liczby powtórzeń $p,r$ sumują się do $O(2^n)$ przez ciąg geometryczny, a ostatnie $g$ również trzeba zagrać najwyżej $2^n$ razy. Przy rozbieżności górnej liczności wystarcza liczba prywatnych odczytów ograniczona rozmiarem lewej konfiguracji plus jeden, czyli nadal $O(2^n)$. [Lemat o rezerwie](../lemmas/powroty-po-odbudowie.md)

## Na których indeksach można powtarzać pierwszą regułę?

**PROVED.** Niech $S\subseteq\mathbb N_{>0}$ będzie dowolnym zbiorem. Wymagamy, aby Spoiler na **każdej** wizycie w dokładnym $z_n$ wybierał lewe $b_B$ dla $n\in S$, a lewe $a$ dla $n\notin S$. Istnieje jedna strategia wygrywająca ze wszystkich dodatnich $z_n$ przy takim wymaganiu wtedy i tylko wtedy, gdy $\mathbb N_{>0}\setminus S$ jest nieograniczony. Dotyczy to obu gier.

Jeśli $S$ zawiera ogon, rozpoczynamy w nim. Po narzuconym $b_B$ Duplikator stosuje swój przepis aż do uzyskania identycznej pary lub pierwszego czystego położenia z $l=0$. Jeżeli to ostatnie nie nastąpi, przepis odpowiada w nieskończoność. Jeżeli nastąpi, jest to kolejne dokładne $z_j$ z $j\ge 2^n$ w tym samym ogonie. Duplikator ponawia przepis. W każdym przypadku Spoiler przegrywa.

W przeciwną stronę, z $z_n$ dla $n\in S$ wykonujemy górny protokół do momentu bezpośrednio po $f$ i przed pierwszym $g$. Po zgodnych odpowiedziach po obu stronach są $B+(2^n-1)P$, dolne liczności $1,0$. Można teraz powtarzać $f$ z $B$, używając jego reguły $B\to2B$. Ponieważ $C$ jest nieobecny, każda odpowiedź z identycznym górnym celem musi również dodać jedno $B$. Robimy to, dopóki suma $\#B+\#P$ nie znajdzie się poza $S$. To następuje po skończonym czasie. Potem zużywamy wszystkie $P$ przez $g$ bez zmiany tej sumy. Wkraczamy na oś w indeksie spoza $S$, gdzie lewe $a$ kończy etap. Od pierwszej niezgodności górnej stosujemy prywatny odczyt. W czasie oczekiwania pozostaje $P>0$, więc nie ma wcześniejszej wizyty na osi. W szczególności przepis działa dla wszystkich indeksów nieparzystych, a nawet przy dowolnie rzadkich wyjątkach od $b_B$, o ile się nie kończą.

**PROVED — koszt narzucenia reguły.** Jeżeli $S$ jest nieskończony, żaden skalarny certyfikat PA nie może realizować zalecanego otwarcia w każdym $z_n$ dla $n\in S$. Wartość skalarnej rangi PA na półprostej ma wzrost co najwyżej liniowy. Tymczasem w rundzie przybywa najwyżej jedno $B$ na stronę, więc wymuszony po tym ruchu powrót wymaga co najmniej $2^n-n$ rund. Gdy $S$ jest zbiorem PA o nieograniczonym dopełnieniu, wystarczą **dwie** współrzędne na dziedzinie obejmującej całą dodatnią oś. Oto konstrukcja. Piszmy $d(k)=\min\{j\ge k:j\notin S\}-k$ dla $k\ge1$. Poniżej stany o zgodnej górze zapisujemy we wspólnej orientacji. Wszystkie podane warunki są PA.

| Stan | Ranga |
|---|---|
| Różne górne wektory | $(0,\min_{H\text{ różnych}}\min(\#H_{\rm L},\#H_{\rm R}))$ |
| $z_n$, $n\ge1$, $n\notin S$ | $(1,0)$ |
| Góra $bB+pP$, $b,p\ge1$, dół $1,0$ | $(1,p+d(b+p))$ |
| Góra $C+bB+tT+d'D+pP$, $t+d'+p>0$, dół $1,0$ | $(2+b,3t+2d'+(1+4\mathbf1_{t>0})p)$ |
| Góra $bB$, dół $2,0$ lub $2,1$ | $(3+b,0)$ |
| $z_n$, $n\in S$ | $(3+n,0)$ |

Przy różnych górnych wektorach używamy prywatnego odczytu. W trzecim wierszu $f$ dodaje $B$ i zmniejsza $d(b+p)$ o jeden; stosujemy ten ruch tylko przy $b+p\in S$. W przeciwnym razie $g$ zmniejsza $p$, zachowując $b+p$. Przy $p=1$ wchodzimy w drugi wiersz. W czwartym wierszu przy $t>0$ stosujemy $p$ lub $y$, przy $t=0,d'>0$ stosujemy $r$, przy $t=d'=0,b>0$ stosujemy $x$, a przy $t=d'=b=0$ stosujemy $f$. Druga współrzędna maleje w pierwszych trzech rodzajach ruchu $p,y,r$, pierwsza w $x$ lub przy wyjściu przez $f$. Przy $f$ mamy $p>0$, co zapewnia wejście do trzeciego wiersza. W piątym wierszu lewe $a$ daje niezgodność góry lub przejście do czwartego, w ostatnim lewe $b_B$ daje niezgodność lub piąty wiersz przy $b=n-1$. Każdy ruch spełnia ścisły spadek po wszystkich odpowiedziach. Dla $S$ złożonego z indeksów nieparzystych minimalny wymiar certyfikatu realizującego **te otwarcia** wynosi więc dokładnie dwa.

## Pełna klasyfikacja zgodnych rang dla dowolnego zbioru indeksów

**PROVED.** Niech $E=\mathbb N_{>0}\setminus S$. Na całej dodatniej osi wymagamy jak wyżej lewego $b_B$ na $S$ i lewego $a$ na $E$. Poza osią pozostawiamy Spoilerowi pełny wybór. Wymiar oznacza najmniejsze $k\ge1$ certyfikatu PA o dziedzinie obejmującej oś. Certyfikat jest zgodny, gdy narzucony ruch na każdym punkcie osi w jego dziedzinie prowadzi po wszystkich odpowiedziach do ściśle mniejszej wartości w tej dziedzinie.

| Warunek | Minimalny wymiar zgodnego certyfikatu PA |
|---|---|
| $S$ skończony | $1$ |
| $S$ nieskończony, $E$ zawiera nieskończony postęp arytmetyczny | $2$ |
| $E$ nie zawiera nieskończonego postępu arytmetycznego | Żaden skończony wymiar. Każdy zgodny certyfikat PA przecina oś skończenie. |

Przez postęp rozumiemy $\{a+ih:i\in\mathbb N\}$ z $a,h\ge1$. Nie zakładamy definiowalności $S$ ani strategii towarzyszącej certyfikatowi. Twierdzenie obowiązuje w S i L.

**Konieczność postępu, także dla lokalnej dziedziny.** Ustalmy zgodny certyfikat $(U,\rho)$ i załóżmy, że $D_0=\{n\ge1:z_n\in U\}$ jest nieskończony. Niech $A_0$ będzie zbiorem tych $n\in D_0$, dla których lewy silny $b_B$ z $z_n$ ma po każdej słabej odpowiedzi cel w $U$ o mniejszej randze. Oba zbiory są PA. Dla $D_0$ wystarczy podstawić półprostą do definicji dziedziny. Dla $A_0$ kwantyfikujemy po słabych odpowiedziach przy użyciu K1, grafu rangi i porządku leksykograficznego. Mamy $D_0\setminus A_0\subseteq E$.

Gdyby $D_0\setminus A_0$ był skończony, wybierzmy $n\in D_0$ powyżej wszystkich wyjątków. Na każdej napotkanej osiowej pozycji o indeksie z $A_0$ wybierajmy $b_B$, wszędzie indziej jakikolwiek ruch certyfikatu. Jest to strategia wygrywająca, bo po każdej odpowiedzi pozostaje w $U$ i zmniejsza rangę. Przepis Duplikatora po pierwszym $b_B$ wymusza jednak wizytę w $z_j$ z $j\ge2^n>n$. Mamy $j\in D_0$, więc także $j\in A_0$. Ponawiając ten sam przepis, dostajemy nieskończony ciąg ścisłych spadków. Zatem $D_0\setminus A_0$ jest nieskończonym jednowymiarowym zbiorem PA. Jego ostateczna okresowość daje nieskończony postęp zawarty w $E$.

**Dostateczność i wymiar.** Jeżeli $Q\subseteq E$ jest takim postępem, zastosujmy poprzednią tabelę rangi dwuwymiarowej do zbioru PA $S'=\mathbb N_{>0}\setminus Q$. W każdym $z_n$ dla $n\in S'$ dodatkowo wolno zagrać lewe $a$ w zgodzie z tą samą rangą. Każda odpowiedź musi poświęcić co najmniej jedno $B$, więc przechodzi do pierwszego wiersza tabeli. Można zatem na $S'\setminus S$ wybrać $a$; na $S$ już działa $b_B$, na $Q$ już działa $a$. Dla nieskończonego $S$ skalar wyklucza wykładnicza dolna granica czasu.

Dla skończonego niepustego $S$ wybierzmy strategię z tabeli bezpośrednio dla $S$ i rozwińmy jej drzewa odpowiedzi ze skończenie wielu $z_n$ dla $n\in S$. Z każdego stanu jest skończenie wiele słabych celów jednej rundy, gdyż każdy cichy krok zmniejsza wagę o wagach $2$ dla góry i $1$ dla $A$. Wszystkie gałęzie kończą się przez spadek rangi. Z lematu Königa zbiór $F$ odwiedzanych pozycji jest skończony. Przy ustalonym pozycyjnym wyborze ruchu wszystkie odpowiedzi z $F$ pozostają w $F$. Pozycjom w $F$ przypiszmy wysokość w tym skończonym grafie przejść. Niech $c$ przewyższa największą taką wysokość. Poza $F$ włączmy do dziedziny wszystkie pary o różnych górach, z rangą $c+k$, gdzie $k$ jest mniejszą licznością na współrzędnej wybranej jak w pierwszym wierszu tabeli. Włączmy też pozostałe $z_n$ z rangą $c+n+1$. Po ich lewym $a$ różnica na $B$ daje $k\le n-1$. Przy prywatnym odczycie parametr $k$ ściśle maleje albo brak odpowiedzi. Każde wejście do $F$ obniża rangę. Otrzymana funkcja jest PA, bo korekta na $F$ jest skończona. Dla $S=\varnothing$ wystarcza ten sam wzór z $F=\varnothing$, $c=0$.

**Przykład.** Gdy $E=\{2^i:i\ge0\}$, z każdego $z_n$ dla $n\in S$ Spoiler przy odpowiedziach zachowujących zgodność góry może skierować powrót do dowolnej potęgi dwójki o wartości co najmniej $2^n$. Po pierwszej rozbieżności górnej wygrywa przez odczyt prywatny. W każdym punkcie osi o indeksie z $E$ od razu wybiera $a$. Wygrywa z każdego $z_n$. Rosnące odstępy między potęgami dwójki wykluczają nieskończony postęp arytmetyczny zawarty w $E$. Każdy zgodny certyfikat PA dowolnego skończonego wymiaru obejmuje więc tylko skończenie wiele punktów osi. W tej konstrukcji zbiór wyjątków narzucamy Spoilerowi z zewnątrz.

**PROVED — przeszkoda przy próbie wymuszenia zbioru wyjątków przez gramatykę.** W dowolnej BPP na półprostej wspólnego kontekstu $u_n=(p+nv,q+nv)$ zbiór indywidualnie wygrywających silnych otwarć jest od pewnego indeksu stały. Ustalmy stronę i jedną regułę. Od pierwszego indeksu, gdzie reguła jest legalna, pozostaje legalna. Jeżeli w $u_n$ istnieje po niej słaba odpowiedź do pary bisymilarnej, to w $u_m$, $m\ge n$, wykonujemy ten sam atak i tę samą odpowiedź, zachowując po obu stronach $(m-n)v$. Nowa para jest bisymilarna przez kongruencję. Gdy takiej odpowiedzi brak, po każdej odpowiedzi Spoiler ma wygrywającą kontynuację. Na ogonie legalności reguła może zatem najwyżej raz przejść od wygrywającej do przegrywającej. Stron i reguł jest skończenie wiele. W szczególności nie da się na tej osi uczynić ustalonego silnego otwarcia wygrywającym dokładnie na potęgach dwójki. Zmienność musi dotyczyć kosztu lub zgodności dalszych wyborów. Argument dotyczy ustalonej silnej reguły również wtedy, gdy później wolno atakować słabo.

## Ranga globalna

**PROVED.** W tej gramatyce bisymilarność jest identycznością. Wszystkie nierówne pary mają jedną rangę PA w $\mathbb N^3$ w S i L. Przy różnych górnych wektorach używamy $(0,0,k)$, gdzie $k$ jest najmniejszą z mniejszych liczności po współrzędnych różniących strony. Wybieramy prywatny odczyt tej współrzędnej.

Przy jednakowym górnym wektorze piszmy $b,c,t,p,d$ na liczności $B,C,T,P,D$, a $i,j$ na różne liczności $A$. Rangą jest

$$\big(1+\min(i,j),\quad 2c+\mathbf1_{c>0}b,\quad 2d+(1+4\mathbf1_{t>0})p+3t\big).$$

Zawsze atakuje strona bogatsza w $A$. Przy niezgodnej odpowiedzi górnej pierwsza współrzędna rangi spada do zera. Przy zgodnej odpowiedzi w następujących krokach górnych mniejsza dolna liczność nie rośnie. Każdy wskazany atak jest bazowy i w źródle nie ma typów z jego ostatniej kolumny.

- Przy $t>0$ i $p>0$ wybieramy $p$, czyli $P\to2D$. Ostatnia współrzędna spada o jeden. Przy $t>0,p=0$ wybieramy $y$, co zmniejsza ją o jeden również przy zniknięciu ostatniego $T$.
- Przy $t=0,c>0,b=0$ wybieramy $f$, co obniża drugą współrzędną. Przy $t=0,c>0,b>0$ najpierw wybieramy $r$ jeśli $d>0$, co obniża ostatnią współrzędną o jeden. Jeśli $d=0$, wybieramy $x$, co obniża drugą.
- Przy $t=c=0$ wybieramy $r$ gdy $d>0$, następnie $g$ gdy $d=0,p>0$. Oba obniżają ostatnią współrzędną. Gdy pozostają tylko $B$, wybieramy $a$ z dolnego $A$. Zgodna górna odpowiedź musi zużyć dolne $A$, więc pierwsza współrzędna spada, a nierówność dolnych liczności zostaje zachowana.

Każda para identyczna jest bisymilarna. Na wszystkich pozostałych podany certyfikat wygrywa. Wymuszony wykładniczy powrót dotyczy konkretnego pierwszego ruchu, mimo że inne otwarcie na tej samej półprostej spełnia K12.

**PROVED — trzy współrzędne są konieczne w obu wariantach.** Rozpocznijmy tę samą strategię Duplikatora z $((k+1)A,kA)$, bez górnych tokenów. Do wygranej potrzebna jest wizyta w czystej pozycji z $l=0$. Dla $t=k,k-1,\ldots,0$ oznaczmy przez $b_t$ liczbę $B$ przy pierwszej czystej wizycie z $l=t$. Wszystkie takie wizyty następują w tej kolejności, ponieważ aby obniżyć $l$ o jeden, trzeba zacząć w czystej pozycji. Mamy $b_k=0$. Między wizytami dla $t$ i $t-1$ bierzemy ostatnie czyste $a$ obniżające $l$ z $t$ do $t-1$. U źródła ma co najmniej $b_t$ kopii $B$ przez niemalejące $|s|+l$. Do pierwszej czystej pozycji o dolnym poziomie $t-1$ ten poziom jest stały. Dowód podwojeń z $W$ dotyczy dowolnego takiego stałego poziomu, bo na nieczystych źródłach w L ponownie $\delta=0$. Otrzymujemy

$$b_{t-1}\ge 2^{b_t+1}.$$

W jednej słabej rundzie może przybyć najwyżej jedno $B$ na stronę. Jeśli $E(x)=2^{x+1}$, to przeciw każdej wygrywającej strategii rozegrano co najmniej $E^{k}(0)$ rund do tej wizyty. Tymczasem każda ranga PA do $\mathbb N^2$ obejmująca te pary ogranicza czas gry wykładniczo w $k$. Dla pełności, obie współrzędne funkcji PA mają liniowe ograniczenie w rozmiarze argumentu (rozkład semiliniowego grafu). Waga $2$ na typach górnych i $1$ na $A$ maleje na każdym kroku cichym, a w rundzie przyrasta co najwyżej o stałą. Pierwsza współrzędna rangi pozwala więc na $O(k+1)$ bloków o stałej jej wartości. Jeśli blok zaczyna się po $h$ rundach, jego długość wynosi $O(k+h+1)$ przez drugą współrzędną. Iteracja tego ograniczenia daje $2^{O(k+1)}$ rund. Przeczy to dolnej granicy nawet na nieskończonej podrodzinie. Jest to ten sam mechanizm ograniczenia wymiaru, którego używa wcześniejsza [hierarchia](../examples/hierarchia.tex).

**PROVED — konsekwencja dla badań nad skalowaniem.** Dla tego jednego ustalonego otwarcia relacja „Spoiler po otwarciu wygra, unikając każdego $z_j+u$ dla $j\ge t$” ma na $n\ge1$ postać $t\ge 2^n+1$. Nie jest definiowalna w PA, bo jej minimalny próg wyznaczałby funkcję PA o wzroście wykładniczym. Dowiedziono więc niedefiniowalności ilościowej własności **strategii po zadanej regule** w gramatyce, dla której istnieje globalna ranga PA. **OPEN.** Aby w ten sposób wykluczyć wszelką globalną rangę PA, trzeba jeszcze uniemożliwić wybór jednego dobrego otwarcia na ogonie w sensie K12. [Ścisły warunek na wszystkie otwarcia](../lemmas/budzet-powrotu.md)
