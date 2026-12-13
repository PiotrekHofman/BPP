# Rangi przeciw stronie o skończonym ilorazie słabej bisymilarności

**Cel.** Jak wiele klas słabej bisymilarności musi być osiągalnych z jednego korzenia kontrprzykładu dla strategii pozycyjnych PA? Gramy na zwykłych skończonych konfiguracjach BPP. W L obaj gracze wykonują pojedyncze słabe ruchy, w S atak jest silny. Liczba rund do wygranej obejmuje ostatni atak bez odpowiedzi.

**PROVED.** Dla danej gramatyki i liczby całkowitej $N\ge1$ można obliczyć zbiór wszystkich par nierównoważnych, z których przynajmniej jedna strona ma najwyżej $N$ klas osiągalnych konfiguracji względem słabej bisymilarności. Na całym tym zbiorze istnieje jedna efektywnie konstruowalna skalarna ranga PA w L. W S istnieje jeden efektywnie konstruowalny certyfikat PA do $\mathbb N^2_{\rm lex}$ obejmujący ten zbiór. Oba certyfikaty dają pozycyjną strategię PA. W konsekwencji pojedyncza para bez wygrywającej strategii PA wymaga po obu stronach nieskończenie wielu osiągalnych klas.

### Porównanie z jednym układem skończonym

Niech $T$ będzie skończonym systemem przejść nad wspólnym alfabetem, z dodanymi wszystkimi jego zwykłymi słabymi ruchami. Na sumie rozłącznej gramatyki i $T$ piszemy $R_i$ dla aproksymanty L. Jest to relacja równoważności. Wybieramy $k\ge1$ tak duże, by ograniczenie $R_{k-1}$ do $T\times T$ było już bisymilarnością w $T$. Można to ustalić w samym systemie skończonym, bo w grze na dwóch stanach z $T$ wszystkie dalsze stany pozostają w $T$. Każdy przekrój $xR_i t$ jest efektywnie PA dla skończonego $i$ i $t\in T$, przez iterację warunków ruchu.

Niech $B=\{x:\forall t\in T\quad \neg(xR_k t)\}$. Dla konfiguracji $x$ i $t\in T$ zachodzi

$$
x\approx t\quad\Longleftrightarrow\quad xR_k t\ \land\ \operatorname{Reach}(x)\cap B=\varnothing.
$$

Z pary bisymilarnej każdy krok po stronie konfiguracji ma dopasowanie kończące w bisymilarnej parze. Daje to warunek po prawej. Odwrotnie, dla każdego $y\in\operatorname{Reach}(x)$ istnieje $s_y\in T$ takie, że $yR_k s_y$. Sprawdzamy relację wszystkich $(y,s)$ z $y\in\operatorname{Reach}(x)$ i $yR_k s$. Po dowolnym słabym ataku z dowolnej strony istnieje odpowiedź do $y'R_{k-1}s'$. Wybieramy $s_{y'}$ dla osiągalnego $y'$. Przez przechodniość $s'R_{k-1}s_{y'}$, więc $s'\approx s_{y'}$ w $T$. Stąd $y'R_k s'$. Relacja jest bisymulacją. Kryterium oparte na osiągalności w porównaniach ze skończonymi systemami występuje w literaturze. [Jančar, Kučera i Mayr, *Deciding bisimulation-like equivalences with finite-state processes*](https://doi.org/10.1016/S0304-3975(00)00027-X)

Niech $d(x)$ będzie długością najkrótszej silnej ścieżki z $x$ do $B$, uwzględniając wszystkie kroki ciche, z wartością $\infty$ przy braku ścieżki. Graf skończonych wartości jest efektywnie PA dzięki osiągalności BPP z zadanymi licznościami etykiet. Niech $a(x,t)$ będzie najmniejszą liczbą $i-1$, gdzie $1\le i\le k$ i para odpada z $R_i$, również z wartością $\infty$ przy braku świadka. Na parach nierównoważnych skończona i efektywnie PA jest funkcja

$$
r(x,t)=\min\{a(x,t),\ k+d(x)\}.
$$

Jeśli minimum osiąga $a(x,t)$, wybieramy z właściwej strony słaby atak, którego każde dopasowanie obniża ograniczony poziom. Gdy obowiązuje drugi składnik, musi być $d(x)>0$, gdyż w $B$ pierwszy składnik wynosi najwyżej $k-1$. Wykonujemy silny pierwszy krok najkrótszej ścieżki z $x$ do $B$. Po każdej odpowiedzi odległość maleje i ranga w celu jest mniejsza. Jeśli odpowiedzi brak, wygrana jest natychmiastowa. W szczególności duża liczba możliwych odpowiedzi przeciwnika nie wymaga zwiększenia wymiaru rangi w L. [Definiowalność kroków i liczności etykiet, Hofman i Totzke, lemat 3.6](https://arxiv.org/pdf/1208.2751#page=6)

### Przeniesienie wyboru na rzeczywiste konfiguracje

Bierzemy jako $T$ sumę rozłączną wszystkich skończonych systemów nad ustalonym alfabetem mających co najwyżej $N$ stanów, z domknięciem na ruchy słabe. Suma jest skończona i efektywna. Konfiguracja $q$ ma co najwyżej $N$ osiągalnych klas dokładnie wtedy, gdy jest bisymilarna pewnemu $t\in T$. W jedną stronę bierzemy osiągalny iloraz grafu ruchów słabych. Złożenie cichych i widocznych krawędzi w tym ilorazie zachowuje te same krawędzie, bo bisymilarne stany dopasowują ruchy słabe. W drugą stronę każda osiągalna konfiguracja jest bisymilarna jakiemuś stanowi odpowiedniej składowej $T$. Predykat $q\approx t$ jest obliczalny w postaci formuły PA przez powyższe kryterium.

Dla rzeczywistej pary $(p,q)$ bierzemy minimum skończonych rang $r(p,t)$ po wszystkich $t\approx q$ oraz $r(q,t)$ po wszystkich $t\approx p$. Jego dziedziną jest dokładnie zbiór z twierdzenia. Wybierzmy przypisanie osiągające minimum, na przykład $q\approx t$. Gdy atakujemy z $p$, każda odpowiedź z $q$ przenosi się na odpowiedź z $t$ do stanu bisymilarnego nowej prawej konfiguracji. Gdy atak był przewidziany z $t$, w rzeczywistej grze wybieramy z $q$ słaby ruch do konfiguracji bisymilarnej wskazanemu skończonemu celowi. Odpowiedzi z $p$ są te same. W obu przypadkach nowa para ma jedną z kandydujących wartości ściśle mniejszą. Wybór ataku realizujemy efektywnie w PA, biorąc pierwszy w porządku długość-leksykograficznym spośród wszystkich legalnych ruchów zapewniających spadek. Certyfikat L w jednym wymiarze daje certyfikat w S w dwóch wymiarach przez rozpisanie fazy. [Lemat F1](fazy-na-hierarchii.md)

**PROVED — liczba zmian strony.** Można przyjąć $k=2N$. Dwa dowolne stany $T$ pozostają łącznie w najwyżej dwóch składowych, mających razem co najwyżej $2N$ stanów. Na tej sumie każdy ścisły krok rafinacji rozszczepia klasę, więc $R_{2N-1}$ jest już bisymilarnością. Na rzeczywistych parach odrzuconych do poziomu $k$ wskazujemy wprost ruch obniżający pierwszy poziom odrzucenia. Na pozostałych parach dziedziny dokładnie jedna ze stron ma co najwyżej $N$ klas. Gdyby obie miały takie przedstawienia, para byłaby rozróżniona już w $T$ do poziomu $k-1$. Prowadzimy wówczas najkrótszą ścieżkę do $B$ po stronie przeciwnej do tej o ograniczonym ilorazie. Ta ostatnia w każdej odpowiedzi zachowuje ograniczenie $N$. Aż do pierwszej pary odrzuconej na poziomie $k$ strona ataku pozostaje więc ta sama. Potem wystarcza najwyżej $k$ pojedynczych słabych ataków. Otrzymujemy jedną strategię PA w L z najwyżej $2N$ zmianami strony na każdej gałęzi ze wszystkich rozważanych par.

W grze słownej, w której Spoiler podaje cały ślad widoczny i cel przed odpowiedzią, może również od razu zagrać ścieżkę do $B$, jeśli jej potrzebuje. Dowolny cel odpowiedzi ze strony o ograniczonym ilorazie nadal jest bisymilarny stanowi $T$, więc w parze docelowej działa granica $k$. Jeżeli ślad był pusty, jest to wyzwanie ciche. Zatem w tej konwencji wystarcza jednolicie $2N+1$ rund słownych. Stwierdzenie o liczbie rund nie wymaga kodowania dowolnego słowa jako wyjścia funkcji PA.

### Przykład ostrości przejścia z L do S

**PROVED.** Istnieje para $(F,Y)$, dla której z lewej są osiągalne co najwyżej cztery klasy, z prawej co najwyżej trzy, Spoiler wygrywa optymalnie w trzech rundach L, a w S ostatnim przeżytym poziomem jest $\omega$. Tym samym w S jedna pozycja z obu stronami o skończonym ilorazie może wykluczać rangę skalarną, nawet bez wymogu definiowalności.

Weźmy typy $Y,D,U,F$ z regułami

$$
Y\xrightarrow\tau Y+D,\qquad Y\xrightarrow b0,\qquad
D\xrightarrow\tau0,\qquad D\xrightarrow a D,\qquad
U\xrightarrow a U,\qquad F\xrightarrow a F,\qquad
F\xrightarrow b 0\mid D\mid U.
$$

Wszystkie $Y+nD$ są wzajemnie cicho osiągalne, więc są bisymilarne. Wszystkie $nD$ dla $n>0$ są bisymilarne. Każdy dodatni stan ma słaby ruch $a$ zarówno do stanu dodatniego, jak i do zera, a także cichy ruch do obu tych klas. Z $F$ osiągalne są tylko $F,D,U,0$.

Po silnym $F\xrightarrow b U$ odpowiedzi z $Y$ to dokładnie $mD$, $m\ge0$. W L z $(U,mD)$ Spoiler może z prawej jedną cichą rundą usunąć wszystkie $D$, następnie z lewej zagrać niedopasowane $a$. Dla $m>0$ obie strony mają i słabe $a$, i słabe $\tau$, więc Duplikator przeżywa jedną rundę L. We wszystkich parach $(F,Y+nD)$ każde słabe otwarcie poza lewym $b$ do $U$ ma odpowiedź do pary bisymilarnej lub znowu do $(F,Y+jD)$. W szczególności słabe $b$ z prawej kończy z zerem lub dodatnim stosem $D$, co lewa strona dopasowuje odpowiednio do $0$ lub $D$. Słabe $a$ lub $\tau$ zachowuje znaczniki. Lewe $b$ do $D$ lub $0$ prawa strona dopasowuje, generując albo usuwając tokeny. Po lewym $b$ do $U$ można zawsze zostawić dodatni stos. Indukcja dla dwóch pierwszych poziomów daje przeżycie dwóch rund z korzenia przy swobodnym wyborze otwarcia. Trzecią rundę wymusza podany atak.

W S para $(U,mD)$ ma poziom dokładnie $m$. Spoiler może kasować z prawej po jednej kopii, na co $U$ odpowiada tylko postojem, a po $m$ dopasowanych ruchach rozstrzyga lewe $a$. Dla każdego $h\le m$ Duplikator przeżywa $h$ rund. Po silnym $a$ z dowolnej strony można zachować obie liczności, a po cichym skasowaniu z prawej zostaje co najmniej $h-1$ kopii.

Indukcja po $h$ daje $(F,Y+nD)\in R_h^{\rm S}$ dla każdego $n$. Pozostałe ataki pokrywa ten sam opis co w L. Po silnym $F\xrightarrow b U$ wybieramy $m\ge h$, generując dostatecznie wiele kopii przed $b$. Żadna skończona odpowiedź na ten atak nie przetrwa wszystkich poziomów. Para trafia więc poza $R_{\omega+1}^{\rm S}$, podczas gdy należy do $R_\omega^{\rm S}$. Wielkość na początku wynosi po jednym tokenie. Każda wygrywająca strategia w S musi z tego korzenia dopuszczać dowolnie długie skończone partie.

**Zakres i luka dla głównego pytania.** Wynik obejmuje dowolną drugą stronę w rzeczywistej BPP. Dowolny lokalny kontrprzykład dla strategii PA musi ominąć tę dziedzinę. Przy braku skończonego ograniczenia liczby klas po obu stronach nie ma tu jednej skończonej listy $T$ zapewniającej rozpoznanie typów osiągalnych stanów w ustalonej głębokości. **OPEN.** Czy pewna para spoza tej dziedziny nie ma żadnej strategii PA pomimo wygranej Spoilera?
