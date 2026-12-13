# Progi skończonych aproksymant zależne od typu tokenu

**Cel.** Określić, jak długo musi trwać test rosnącej liczności w BPP, gdy ciche reguły prowadzą do niższych typów. Konfiguracje są skończone. W S Spoiler atakuje silnie, w L słabo. W obu wariantach Duplikator odpowiada słabo. Uwzględniamy pusty słaby ruch cichy.

**PROVED — punkt wyjścia.** Wcześniejsza notatka podaje jednolity próg obcięcia $c_0=0$, $c_{h+1}=d c_h+1$ dla $d$ typów i wynikającą z niego dychotomię na półprostych. Poniżej próg dla typu uwzględnia wyłącznie jego możliwych cichych potomków. Pozwala to uzyskać oszacowanie wielomianowe przy uporządkowanych cichych regułach. [Wcześniejszy wynik, rozdział „Skończona głębokość oznacza ograniczone liczenie”](../discussions/podsumowanie.tex) · [Konwencje aproksymant](certyfikaty.tex)

## Ile linii pochodzenia trzeba odtworzyć?

W skończonym grafie na typach prowadzimy krawędź z $X$ do każdego typu występującego po prawej stronie cichej reguły z $X$. Niech $D(X)$ oznacza typy osiągalne w tym grafie z $X$, łącznie z samym $X$. Dla każdego $h\ge0$ określamy

$$
T_0(X)=0,\qquad T_{h+1}(X)=1+\sum_{Y\in D(X)}T_h(Y),
\qquad [p]_h(X)=\min(p(X),T_h(X)).
$$

**PROVED — dopasowanie z zachowaniem obcięcia celu.** Jeśli $[p]_{h+1}=[q]_{h+1}$, to dla każdego silnego ruchu z $p$ istnieje silny ruch o tej samej etykiecie z $q$, po którym obcięcia celów na poziomie $h$ są równe. Ta sama własność zachodzi dla słabego ruchu dopasowywanego słabym. Oba twierdzenia działają też po zamianie stron.

**Dowód.** Rozłóżmy ustalone wykonanie z $p$ do $p'$ na przebiegi potomków poszczególnych tokenów początkowych. Słaby ruch widoczny ma jedną linię pochodzenia zawierającą krok widoczny. Przy ruchu silnym, także cichym, wyróżnijmy linię wykonującą jego jedyny krok. W słabym ruchu cichym nie wyróżniamy żadnej linii. Każda linia poza wyróżnioną ma wyłącznie kroki ciche, więc wszystkie jej końcowe tokeny mają typ należący do $D(X)$ dla typu korzenia $X$.

Dla każdego typu $Y$ wybierzmy w $p'$ dokładnie $\min(p'(Y),T_h(Y))$ tokenów. Zaznaczmy ich korzenie i korzeń wyróżnionej linii, jeśli taka jest. Wśród korzeni typu $X$ zaznaczono najwyżej $T_{h+1}(X)$ tokenów. Poza jednym wyróżnionym korzeniem tylko wybrane tokeny z typów należących do $D(X)$ mogły wymagać zaznaczenia korzenia typu $X$.

Dla każdego $X$ o równych początkowych licznościach w $p,q$ skopiujmy wszystkie przebiegi. Gdy liczności są różne, obie wynoszą co najmniej $T_{h+1}(X)$. W $q$ kopiujemy po jednym wystąpieniu wszystkich zaznaczonych linii tego typu. Pozostałe korzenie odpowiedzi mogą powtórzyć przebieg dowolnego niezaznaczonego korzenia tego typu z $p$. Nie wniesie on żadnego tokenu typu $Y$ z $p'(Y)<T_h(Y)$, bo przy takim $Y$ wybraliśmy każdy końcowy token.

Jeżeli w $p$ nie ma niezaznaczonego korzenia typu $X$, to liczba zaznaczonych korzeni typu $X$ osiągnęła maksimum $1+\sum_{Y\in D(X)}T_h(Y)$. W szczególności liczba wybranych tokenów o typach w $D(X)$ wynosi co najmniej tę sumę bez jedynki, więc dla każdego $Y\in D(X)$ mamy $p'(Y)\ge T_h(Y)$. Dodatkowe korzenie $X$ w $q$ zostawiamy wtedy nieruchome. Zwiększenie liczności samego $X\in D(X)$ nie zmienia obcięcia. Ten argument obejmuje $h=0$.

Po złożeniu tych przebiegów uzyskaliśmy w celu co najmniej wymaganą liczbę tokenów na wszystkich nasyconych współrzędnych i dokładną liczbę na pozostałych. W ruchu słabym możemy przepleść ciche kroki, zachowując ewentualny jedyny krok widoczny. W ruchu silnym wszystkie linie poza wyróżnioną były nieruchome i odtworzyliśmy dokładnie jedną produkcję. ∎

**PROVED — oba warianty gry.** Przynależność $(p,q)$ do $R_h^V$ zależy wyłącznie od $[p]_h,[q]_h$, dla $V=\mathrm S,\mathrm L$. Indukcja po $h$. Przy $h=0$ wszystkie pary należą do aproksymanty. Na następnym poziomie poprzednie twierdzenie daje równe zbiory obciętych celów silnych ataków przy zastąpieniu stanu innym o tym samym obcięciu. To samo zachodzi dla celów słabych ataków i słabych odpowiedzi. Warunek dopasowania w obie strony zależy już tylko od relacji na obciętych celach na poziomie $h$. Nie zakładamy przechodniości aproksymant S.

## Wielomian przy uporządkowanych typach

**PROVED.** Jeśli istnieje porządek $X_1,\ldots,X_d$ z $D(X_i)\subseteq\{X_1,\ldots,X_i\}$, to dla $h\ge1$

$$T_h(X_i)\le {h+i-1\choose i}.$$

Warunek obejmuje ciche reguły wytwarzające wyłącznie typy niższe. Dopuszcza również ciche wytwarzanie kolejnych kopii tego samego typu i nie wymaga cichego kasowania. Dla $h=1$ progi wynoszą jeden. Krok indukcji korzysta z $1+\sum_{j=1}^i{h+j-1\choose j}={h+i\choose i}$.

**PROVED — dokładniejszy stopień oszacowania.** W tym samym porządku niech $N_{XY}$ wynosi jeden dla $Y\in D(X)\setminus\{X\}$, a poza tym zero. Macierz $N$ jest ściśle trójkątna. Dla wektora jedynek $\mathbf1$ mamy

$$T_h=\sum_{j=0}^{d-1}{h\choose j+1} N^j\mathbf1.$$

Istotnie, rekurencja daje $T_h=\sum_{s=0}^{h-1}(I+N)^s\mathbf1$. Rozwinięcie dwumianowe i zsumowanie współczynników daje wzór, gdzie $\binom{h}{u}=0$ dla $u>h$. Stopień wielomianu dla $X$ jest równy liczbie typów w najdłuższym ścisłym łańcuchu zaczynającym się w $X$ w relacji cichego pochodzenia: $N^j\mathbf1$ liczy łańcuchy o $j$ ścisłych przejściach. Jest to stopień wyprowadzonego progu. Minimalność progu pozostaje osobnym pytaniem.

## Co to daje na osi o różnych przyrostach?

**PROVED.** Niech $z_n=(p+nu,q+nv)$ dla nieujemnych wektorów $p,q,u,v$, a $B_h$ będzie maksimum $T_h(X)$ po typach występujących w $u$ lub $v$ (zero przy pustym zbiorze). Dla ustalonego $h$ przynależność do $R^V_h$ jest stała dla wszystkich $n\ge B_h$, bo wszystkie rosnące współrzędne są już nasycone. Jeśli na którymś poziomie ta wspólna wartość jest fałszywa, wszystkie niższe poziomy także mają stałe wartości na wspólnym ogonie, więc pary mają od pewnego miejsca jeden skończony poziom $e_V$. W przeciwnym razie dla każdego $h$ i każdego $n\ge B_h$ para należy do $R^V_h$. W tym drugim przypadku przy uporządkowanych typach przeżywa zatem co najmniej $h$ rund dla każdego $n\ge\binom{h+d-1}{d}$. Na nierównoważnych parach daje to $e_V(z_n)=\Omega(n^{1/d})$ wzdłuż ogona, jeśli występuje na nim nieskończenie wiele takich par. Dla przyrostów wyłącznie najniższego typu mamy już $B_h=h$.

**DISPROVED — przeniesienie dokładnej długości z modelu arytmetycznego.** Na żadnej takiej osi uporządkowanej gramatyki nie można zrealizować wysokości $v_2(n)$ ani wysokości nieograniczonej, ale wszędzie $O(\log(n+1))$. Pierwszy profil wykluczała już jakościowa dychotomia dla dowolnych BPP, drugi wyklucza nowe oszacowanie wielomianowe w uporządkowanej klasie. Poziom $e_V$ i liczba rund do pierwszego niedopasowania różnią się o jeden przy skończonym $e_V$. [Kontrmodel z ruchem $2t\to3t$](../proof_attempts/ranga-na-wielokrotnosciach.md)

**OPEN.** Nie znamy ostrego rzędu progu dla danej gramatyki ani realizacji arytmetycznego wymogu spadku rangi przy dłuższych przebiegach BPP. Oszacowanie dotyczy głębokości rozróżnienia, a nie wartości każdego możliwego certyfikatu PA.
