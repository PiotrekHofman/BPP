# Jeden ustalony atak rozpoznaje dowolny zbiór reszt

**Cel.** Sprawdzić w zwykłej słabej bisymulacji, czy podzielność, potrzebna w próbach wykluczenia rangi PA, może decydować o powodzeniu pierwszego ruchu. Przez powodzenie odpowiedzi rozumiemy osiągnięcie pary bisymilarnej. Wszystkie poniższe gramatyki spełniają założenia H10. Reguła przepisuje pojedynczy token, każdy typ może zniknąć cicho, a każda cicha produkcja wytwarza wyłącznie niższe typy. Konfiguracje są skończone. Liczba rund do wygranej obejmuje ostatni atak bez odpowiedzi.

## Cztery typy i parzystość

**PROVED.** Wystarczą typy $G,X,Y,Z$ i następujące reguły:

$$
G\xrightarrow g0,\quad G\xrightarrow\tau0,\quad
X\xrightarrow\tau 2Y,\quad X\xrightarrow\tau 2Z,\quad
Y\xrightarrow a0,\quad Z\xrightarrow b0,\quad
Y\xrightarrow\tau0,\quad Z\xrightarrow\tau0.
$$

Porównujemy $P_n=G+nY+nZ$ i $Q_n=G+nX$. Po **silnym** ataku $g$ z lewego $G$ do $nY+nZ$ Duplikator ma słabą odpowiedź do stanu bisymilarnego dokładnie dla parzystych $n$. Samo twierdzenie o bisymilarnej odpowiedzi stosuje się w S i L.

**Dowód.** Dla $n=2s$ wystarczy rozwinąć $s$ kopii $X$ do $2Y$ i $s$ do $2Z$. Po $g$ można to zrobić także w cichym sufiksie. Ogólnie po odpowiedzi nie ma już $G$. Jeśli pozostała choć jedna kopia $X$, Spoiler może słabym atakiem cichym wyizolować samą $X$, kasując wszystko inne. Po drugiej stronie zostaje czysty multizbiór $uY+vZ$. Gdy brakuje któregoś koloru, $X$ potrafi wykonać jego etykietę. Gdy oba kolory są obecne, można z nich wykonać $ab$, a z jednej $X$ to niemożliwe. Ten argument w L dowodzi nierównoważności. Jeśli odpowiedź jest czysta, zbiory możliwych kolejnych odczytów $a$ i $b$ wyznaczają jej obie liczności. Aby wyniosły po $n$, żadna z $2n$ wytwarzanych jednostek nie może zostać skasowana. Liczba $Y$ musi wówczas być parzysta, więc musi być parzyste $n$. ∎

**PROVED — dokładna długość kontynuacji w grze L.** Dla nieparzystego $n\ge3$ optymalna liczba **dalszych** rund po wskazanym ataku $g$, z najkorzystniejszą odpowiedzią Duplikatora, wynosi dokładnie $n$. Dla $n=1$ wynosi $2$.

**Dowód.** Jeśli odpowiedź zachowała $X$, wyżej opisany atak wygrywa w najwyżej trzech dalszych rundach. W odpowiedzi czystej przy nieparzystym $n$ któregoś koloru jest co najwyżej $n-1$, gdyż łączna liczność nie przekracza $2n$ i dokładna równość obu jest niemożliwa. Powtarzanie brakującego odczytu z lewego stanu daje wygraną w najwyżej $n$ dalszych rundach.

Duplikator może natomiast odpowiedzieć do $(n-1)Y+(n+1)Z$. Dla czystych konfiguracji $R^L_h$ oznacza dokładnie równość liczności każdego z dwóch kolorów po obcięciu na $h$. Jeśli obcięcia są różne, wystarcza powtarzanie odpowiedniej litery. Jeśli są równe, po widocznym ruchu zużywa się jedną jednostkę odpowiedniego koloru, a nadmiar każdego koloru można w obu konfiguracjach cicho skasować. Pozwala to odtworzyć wszystkie obcięcia celów na $h-1$, również przy ruchu cichym bez konsumpcji widocznej. Indukcja daje tezę. Wybrana odpowiedź przeżywa zatem $n-1$ dalszych rund. Dla $n=1$ jedyną odpowiedzią zachowującą $X$ jest sama $X$. Ma obie widoczne etykiety, lecz nie dopasuje słowa $ab$, więc ten przypadek kosztuje dokładnie dwie rundy. ∎

**PROVED — optymalna liczba rund z pary początkowej.** Bez narzucania otwarcia Spoiler potrzebuje w L dokładnie trzech rund z $(P_n,Q_n)$ dla $n\ge2$. Dla $n=1$ wystarczają i są konieczne dwie, a dla $n=0$ strony są identyczne.

**Dowód.** Z prawej Spoiler wykonuje słabe $g$ do jednej $X$, kasując pozostałe $n-1$ kopii. Każda lewa odpowiedź kończy się konfiguracją złożoną tylko z $Y,Z$. Wystarczą najwyżej dwie dalsze rundy z dowodu powyżej. Dla dolnej granicy po dowolnej pierwszej etykiecie $a,b,g,\tau$ obie strony mają te same możliwości co do zbioru gotowych liter w celu. Dowolny podzbiór $\{a,b\}$ uzyskuje się przez kasowanie odpowiednich kolorów. Gdy trzeba najpierw wykonać $a$ lub $b$, z co najmniej dwóch $X$ da się przygotować dwa tokeny każdego koloru, a lewa strona ma początkowo co najmniej po dwa. Znacznik $G$ może niezależnie przetrwać lub zniknąć, chyba że zużyło go $g$. Poziom $R^L_1$ sprawdza dokładnie gotowość widocznych etykiet, gdyż cichy postój jest zawsze możliwy. Zatem obie strony przeżywają dwie rundy. Dla $n=1$ gotowości początkowe są równe, ale prawe słowo $aa$ od razu daje górną granicę dwóch rund. ∎

## Dowolny okres i dowolny zbiór reszt

**PROVED.** Dla każdego $m\ge2$ i każdego $R\subseteq\{0,\ldots,m-1\}$ istnieje gramatyka na **pięciu typach** i para afinicznych rodzin $P_n,Q_n$, dla których ten sam lewy silny atak $g$ ma bisymilarną odpowiedź dokładnie dla $n\bmod m\in R$. Dla wszystkich $n\ge2$ z całej początkowej pary Spoiler wygrywa w L w dokładnie trzech rundach.

Pozostawiamy powyższe reguły dla $G,Y,Z$, a $X$ rozdziela się cicho na $mY$ albo na $mZ$. Piąty typ $B$ ma ciche kasowanie i dla każdego $r\in R$ regułę $B\xrightarrow\tau rY+(m-1-r)Z$. Bierzemy

$$
 P_n=G+nY+((m-1)n+m-1)Z,\qquad Q_n=G+nX+B.
$$

**Dowód.** Po silnym lewym $g$ atakowany cel ma $mn+m-1$ kolorowych tokenów. Tyle wynosi maksimum liczby jego kolejnych widocznych odczytów ze zbioru $\{a,b\}$. Jeśli $R$ jest puste, żadna odpowiedź nie da więcej niż $mn$ odczytów. W pozostałych przypadkach przypiszmy wagę $m$ typowi $X$, $m-1$ typowi $B$ i jeden każdemu kolorowi. Po prawej bez $G$ maksimum łącznej liczby odczytów jest równe sumie tych wag, bo każdą kopię można w pełni rozwinąć i odczytać wszystkie jej kolory.

Odpowiedź bisymilarna musi zachować całą wagę $mn+m-1$. Rozwińmy jej pozostałe $X,B$ cicho bez straty wagi. Duplikator z czystego lewego celu musi móc dopasować to rozwinięcie cicho do stanu bisymilarnego. Każde skasowanie koloru zmniejszyłoby łączną liczbę możliwych odczytów, więc lewa konfiguracja musi pozostać ta sama. Obydwa czyste cele mają zatem identyczne liczności, co sprawdzają osobne odczyty kolorów. Jeśli $j$ kopii $X$ dostarczyło $Y$, a $B$ wybrał $r$, to $n=mj+r$. W drugą stronę, dla $r=n\bmod m\in R$ wybieramy $j=\lfloor n/m\rfloor$ i taką regułę $B$. Dostajemy dosłownie tę samą konfigurację co po lewej. To dowodzi ekwiwalencji dla wszystkich $n$, łącznie z zerem.

Bez narzuconego otwarcia działa ten sam prawy słaby atak $g$ do jednej $X$. Można skasować $B$ i pozostałe $X$. Jedna $X$ umożliwia obie litery osobno i nie umożliwia słowa $ab$. Dowód dolnej granicy dwóch przeżytych rund z poprzedniego przykładu wciąż działa przy $n\ge2,m\ge2$: dodatkowy $B$ można skasować. ∎

**PROVED — zakres klasyfikacji.** W każdej ustalonej zwykłej gramatyce, dla dwóch rodzin afinicznych, ustalonej strony i jednej silnej reguły, warunek „ruch jest legalny i istnieje słaba odpowiedź do pary bisymilarnej” opisuje zbiór ostatecznie okresowy. Relacja słabego kroku ma graf PA, a dla ustalonej gramatyki bisymilarność ma pewien graf PA. Podstawiamy wyrażenia afiniczne i kwantyfikujemy po celu odpowiedzi. Jednowymiarowy zbiór PA jest ostatecznie okresowy. Zatem nasza konstrukcja realizuje wszystkie możliwe wzorce okresowe na ogonie, nawet w podklasie H10. Nie zakładamy efektywnego uzyskiwania formuły bisymilarności z dowolnej gramatyki. [Podstawa arytmetyczna](../literature/podstawy.md)

## Jeden jawny certyfikat skalarny w obu wariantach gry

**PROVED.** Dla całej rodziny par z przykładu parzystości oraz z konstrukcji dowolnych reszt, przy $n\ge1$, istnieje jeden lokalny skalarny certyfikat PA w każdym z wariantów S i L dla danej gramatyki. Zapiszmy stan lewy jako mieszaninę $G,Y,Z$, a stan prawy jako dowolną konfigurację tej gramatyki. Niech $i$ oznacza liczbę lewych $Y$, $x$ liczbę prawych $X$ i $y$ liczbę prawych $Y$. Dla okresu $m$ (przy parzystości $m=2$) wystarcza

$$
 U=\{(p,q): p\text{ zawiera tylko }G,Y,Z,\;mx+y>i\},\qquad
 r(p,q)=2i+\mathbf{1}_{y=0}.
$$

W $U$ prawy zapas przyszłych odczytów $a$ wystarcza, aby pobić lewy. Jeśli $y=0$, koniecznie $x>0$. Spoiler gra z prawej silne $X\xrightarrow\tau mY$. Wartość $mx+y$ zostaje zachowana, liczba lewych $Y$ w cichej odpowiedzi może tylko zmaleć lub pozostać bez zmiany, a wskaźnik $\mathbf{1}_{y=0}$ spada z jedynki do zera. Jeśli $y>0$, Spoiler gra prawe $Y\xrightarrow a0$. Każda lewa odpowiedź konsumuje co najmniej jedno $Y$. Wartość $mx+y$ maleje o jeden i pozostaje większa od nowego $i$. Pierwszy składnik rangi spada co najmniej o dwa, podczas gdy wskaźnik może wzrosnąć najwyżej o jeden. Atak bez odpowiedzi kończy grę. Dziedzina i graf są PA, a oba ataki silne działają też w L. W początkowych parach $x=i=n,y=0$, więc należą do $U$ dla każdego $n\ge1$. Jest to certyfikat lokalny; nie twierdzimy, że obejmuje wszystkie nierównoważne pary gramatyki.

**PROVED — czas w S w pierwszym przykładzie.** Dla czterotypowej gramatyki i $n\ge1$ liczba rund $h_{\mathrm S}$ spełnia
$$
 n+1\le h_{\mathrm S}(P_n,Q_n)\le n+1+\lceil(n+1)/2\rceil .
$$
Dla dolnej granicy pozycja z co najmniej $k$ lewymi $Y$, $k$ lewymi $Z$ i $k$ prawymi $X$ oraz równą obecnością znacznika $G$ przeżywa $k$ rund, gdy po lewej są tylko te kolory i znacznik, a po prawej dodatkowe kolory są dowolne. Z lewego odczytu Duplikator odpowiada, rozwijając w razie potrzeby jeden prawy $X$ w żądany kolor. Na prawy odczyt wystarcza lewy token właściwego koloru. Na silny ruch cichy wystarcza postój, chyba że usunięto $G$, kiedy kopiujemy jego usunięcie. Ruch $g$ zużywa oba znaczniki. W każdym przypadku zostają odpowiednie zapasy dla $k-1$. Dla górnej granicy z prawej rozwijamy silnie $\lceil(n+1)/2\rceil$ kopii $X$ do $2Y$ i żądamy $n+1$ odczytów $a$, których lewa strona nie ma. Zatem optymalny czas tej samej rodziny jest liniowy w S i równy trzem w L dla $n\ge2$.

## Dokładny test proporcji z gry arytmetycznej

**PROVED.** Istnieje również jeden test dla dwóch niezależnych parametrów $n,s\ge0$, który dopuszcza bisymilarną odpowiedź dokładnie dla $(n,s)=(2t,3t)$. Używamy czterech typów z przykładu parzystości, z $X\xrightarrow\tau3Y$ i $X\xrightarrow\tau3Z$ zamiast podwajania. Piąty typ $V$ ma reguły $V\xrightarrow c0$ i $V\xrightarrow\tau0$. Pozycja i wyróżniony silny atak to

$$
\bigl(G+sY+sZ+3nV,\;G+nX+2sV\bigr),\qquad G\xrightarrow g0\text{ z lewej.}
$$

Po stronie atakującej maksymalna długość słowa nad $\{a,b\}$ wynosi $2s$, a maksymalna długość ciągu $c$ wynosi $3n$. Po dowolnej prawej odpowiedzi na $g$ pierwsze maksimum jest co najwyżej $3n$, a drugie co najwyżej $2s$. Bisymilarność zachowuje oba maksima, więc wymaga $2s\le 3n$ i $3n\le 2s$. Stąd $n=2t,s=3t$. Odwrotnie, rozwińmy $t$ kopii $X$ do $3Y$ i pozostałe $t$ do $3Z$, zachowując wszystkie $V$. Obie konfiguracje po $g$ są identyczne. Dla $t>0$ Spoiler nadal ma z pozycji początkowej prawy słaby atak $g$ do pojedynczej $X$. Z lewej po $g$ pozostają wyłącznie kolory oraz ewentualne $V$. Jeśli pozostało $V$, lewy odczyt $c$ wygrywa, a w przeciwnym razie wystarcza poprzedni test pojedynczej $X$ przeciw kolorom. Tak więc nawet na właściwej proporcji całą parę rozróżnia się w najwyżej trzech rundach L.

Samą równość $2s=3n$ można też sprawdzić, porównując dwa zapasy jednego prywatnie odczytywanego typu o licznościach $2s$ i $3n$. Konstrukcja z kolorami pokazuje dodatkowo wybór podziału tokenów w odpowiedzi na ustalony atak. Żaden z tych testów nie zapewnia przejścia całej gry od kodu $2t$ do kodu $3t$.

## Dlaczego dodawanie alternatyw do jednego sterownika nie wystarcza

**PROVED.** Zachowajmy stare reguły $G,Y,Z$ oraz reguły $X\xrightarrow\tau mY$ i $X\xrightarrow\tau mZ$, gdzie $m\ge2$. Dopuszczamy też ciche skasowanie $X$. Do gramatyki dodajmy dowolne nowe typy i reguły z nowymi typami po lewej stronie. Po lewej użyjmy dowolnej **ustalonej** konfiguracji sterującej $P$ w tej gramatyce, dla której zbiór $D=\{u:P\Rightarrow_g u\}$ jest skończony. Wszystkie gramatyki z H10 spełniają warunek skończoności dla każdego ustalonego $P$, bo każda cicha produkcja obniża dodatnią całkowitą wagę konfiguracji. Porównujemy
$$
          (P+iY+jZ,\;G+nX),\qquad i,j,n\in\mathbb N.
$$
Istnieje $k\ge1$ zależne wyłącznie od $P$ i gramatyki, takie że dla wszystkich $n\ge k$ i **wszystkich** $i,j$ Spoiler wygrywa w L w najwyżej $mk+2$ rundach. Ponadto prawy **silny** atak $g$ do $nX$ nie ma żadnej bisymilarnej odpowiedzi, także w S.

**Dowód.** Dla $E=\{a\},\{b\},\{a,b\}$ niech $L_E(s)$ będzie supremum długości skończonych wykonań widocznych nad $E$, liczonych z pominięciem kroków cichych. Zapis $L_{ab}$ oznacza tu dowolne słowo złożone z tych dwóch liter. Każde z trzech supremów jest zachowywane przez bisymilarność i addytywne przy równoległej sumie: ścieżkę można rozłożyć na potomków dwóch składników, a ścieżki obu składników można wykonać kolejno. Dowód działa także dla $\infty$. Jeśli wszystkie trzy wartości są skończone, połóżmy
$$
       d(s)=L_a(s)+L_b(s)-L_{ab}(s).
$$
Mamy $d(Y)=d(Z)=0$ oraz $d(X)=m$, bo z $X$ najdłuższe serie każdego koloru i najdłuższe słowo mieszane mają tę samą długość $m$.

W odpowiedzi z $P+iY+jZ$ jedyny widoczny krok $g$ musi pochodzić od potomków $P$. Każdy cel odpowiedzi ma zatem postać $u+i'Y+j'Z$ dla $u\in D$. Gdy jakaś z trzech wartości dla $u$ jest nieskończona, pozostaje nieskończona po dodaniu kolorów. W pozostałych przypadkach $d(u+i'Y+j'Z)=d(u)$. Wybieramy $k\ge1$ z $mk$ większym od każdego z tych skończonych $d(u)$, co jest możliwe przez skończoność $D$; przy pustym zbiorze takich wartości wystarcza $k=1$.

Z prawej gramy słabe $g$ do dokładnie $kX$, kasując pozostałe $n-k$ jednostek. Wszystkie trzy maksima z $kX$ wynoszą $mk$. Gdyby jakakolwiek odpowiedź miała te same trzy maksima, jej $d$ wynosiłoby $mk$, co wykluczyliśmy. Na różniącej się obserwacji strona o większej wartości wykonuje słowo długości o jeden większej od mniejszego maksimum. Tego słowa druga strona nie dopasuje. Długość wystarczy wziąć co najwyżej $mk+1$, również gdy większa wartość jest nieskończona. Otrzymujemy zapowiedzianą granicę w L. W przypadku prawego silnego $g$ do $nX$ ten sam argument porównuje $mn\ge mk$ z wartościami $d(u)$, dowodząc braku bisymilarnej odpowiedzi. Oszacowanie niezależne od $n$ zostało udowodnione dla słabego otwarcia w L. ∎

**PROVED — ile parametrów może obsłużyć stały sterownik.** Dla tego samego kodowania całe pary $(P+iY+jZ,G+nX)$ mogą być bisymilarne dla **co najwyżej jednego** $n$, nawet jeśli sterownik $P$ ma nieskończenie wiele słabych celów po $g$. Po prawej przed $g$ wszystkie trzy długości $L_a,L_b,L_{ab}$ wynoszą $mn$, ponieważ w śladach nad tymi alfabetami $G$ może jedynie pozostać bezczynny albo zniknąć cicho. Jeśli któreś z trzech supremów dla $P$ jest nieskończone, żadne $n$ nie działa. W przeciwnym przypadku po lewej $d(P+iY+jZ)=d(P)$, a po prawej $d(G+nX)=mn$. Konieczna jest więc równość $mn=d(P)$, niezależnie od $i,j$. Także przy dodatkowym prywatnym liczniku $V$ z regułami $V\xrightarrow c0$, $V\xrightarrow\tau0$ jego wkład do wszystkich trzech długości wynosi zero. Wersja z dwoma dowolnymi **stałymi** sterownikami $P,Q$, mającymi po trzy skończone wartości, wymaga $mn=d(P)-d(Q)$ dla par $(P+iY+jZ,Q+nX)$. Równość jest tylko warunkiem koniecznym. To ograniczenie liczby parametrów opiera się na obserwacjach w pozycji początkowej. Osobny argument z izolacją $kX$ daje wcześniejszą granicę liczby rund niezależną od rozmiaru wejścia przy założeniu o celach po $g$.

Założenie o skończoności $D$ można w tym dowodzie zastąpić istnieniem wspólnej skończonej granicy dla $d(u)$ wśród $u\in D$ o trzech skończonych wartościach. Argument obejmuje dowolne przesunięcia liczności $i,j$ oraz dowolną stałą liczbę dodatkowych kontrolerów ujętych w $P$.

**DISPROVED — stała granica rund bez warunku na cele sterownika.** Poza H10 dodajmy $H\xrightarrow\tau H+X$, $H\xrightarrow\tau0$ i weźmy pary $(G+H,G+nX)$. Po silnym prawym $g$ do $nX$ lewa strona może wytworzyć dokładnie $nX$ i skasować $H$ we własnej słabej odpowiedzi. Początkowe pary są zawsze nierównoważne przez nieskończone $L_a$ po lewej i skończone $mn$ po prawej. Jednak dla każdego skończonego $h$ należą do $R_h^L$ dla wszystkich dostatecznie dużych $n$. W istocie $X\Rightarrow_\tau 0$, więc [lemat o stabilizacji potęg](generatory.tex) daje $H\,R_h^L\,nX$ dokładnie wtedy, gdy $nX\,R_h^L\,(n+1)X$. Ostatnia relacja zachodzi już dla $n\ge h^2$. W istocie $T_h(Y)=T_h(Z)=h$, a $T_{h+1}(X)=1+T_h(X)+2h$, z początkowym $T_0(X)=0$. [Dowód progów zależnych od typu](../lemmas/progi-typow.md) Dodajemy wspólny kontekst $G$. Przykład wyklucza stałą granicę rund, zachowując wniosek o najwyżej jednej wartości $n$.

**DISPROVED — samo wyrównanie trzech obserwacji przez zmienną liczbę jednostek ochroni otwarcie.** W czterotypowym przykładzie parzystości dodajmy nowy typ $W$ z cichym wyborem między $2Y$, $2Z$ i $Y+Z$. Porównajmy $G+nW$ z $G+nX$. Mamy dokładnie te same trzy długości po obu stronach, gdyż $L_a(W)=L_b(W)=L_{ab}(W)=2$ tak jak dla $X$. Lewy **słaby** atak $g$ do $nY+nZ$ nadal ma bisymilarną odpowiedź dokładnie dla parzystych $n$. Mimo to dla $n\ge1$ Spoiler może z lewej wybrać inne słabe $g$ i wyizolować samą $W$. Każda prawa odpowiedź ma postać $xX+yY+zZ$. Jej trzy długości wynoszą $2x+y,2x+z,2x+y+z$. Są wszystkie równe dwóm wyłącznie dla pojedynczej $X$. Przy odmiennych długościach wystarczy ślad długości co najwyżej trzy. Z pary $(W,X)$ Spoiler przechodzi cicho z lewej do $Y+Z$. Jeśli $X$ pozostało nierozwinięte, lewa strona zagra $ab$. Jeśli zostało rozwinięte, po prawej brakuje jednego koloru. Także tu wystarczają trzy dalsze rundy. Cała para początkowa przegrywa w najwyżej czterech rundach L. Ta próba naprawia statystykę odczytów, ale wystawia na atak pojedynczy nowy typ.

**OPEN.** W kontrprzykładzie dla rang każdy wybór strategii Spoilera musi napotkać wymóg, którego jej ranga nie może spełnić. Tutaj niezależny atak z przeciwnej strony daje krótką wygraną. Nawet dołożenie wspólnej reguły $G\xrightarrow\tau X$ nie usuwa tej drogi. W odpowiedzi na prawy słaby atak $g$ lewa kopia $G$ musi wykonać $g$, więc nie może wcześniej stać się $X$. Zbudowanie protokołu, w którym wszystkie przedwczesne wybory mają poprawne odpowiedzi, pozostaje otwarte. [Warunek na strategie po ustalonym otwarciu](../lemmas/ruch-na-polprostej.md)
