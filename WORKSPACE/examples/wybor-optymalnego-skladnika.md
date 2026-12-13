# Kiedy Spoiler musi wybrać szybszą z dwóch wygranych?

**PROVED — zwykła słaba bisymulacja skończonych BPP, wariant S.** Istnieje jedna gramatyka i jedna para początkowa, z której Spoiler wygrywa strategią pozycyjną PA, ale żadna jego wygrywająca strategia pozycyjna PA nie wybiera najszybszego pierwszego ruchu we wszystkich podgrach osiągalnych bezpośrednio po pierwszej rundzie. Dla każdej takiej strategii istnieje odpowiedź Duplikatora po wymuszonym otwarciu, po której ruch wybrany przez tę strategię kosztuje co najmniej jedną dodatkową rundę w najgorszym przypadku, nawet przy optymalnej dalszej grze Spoilera.

**Konwencja.** W S Spoiler wykonuje krok silny z wybranej strony, a Duplikator odpowiada słabo z drugiej. W L oba kroki są słabe. Słaby krok o etykiecie $\tau$ to dowolne $\tau^*$, łącznie z pozostaniem w miejscu. Przez $T$ oznaczamy najmniejszą skończoną liczbę rund gwarantującą Spoilerowi wygraną w S, licząc również rundę bez odpowiedzi. Przy braku skończonego ograniczenia piszemy $T=\infty$. Ruch najszybszy w pozycji o skończonym $T$ to ruch, po którym Spoiler nadal może zagwarantować wygraną w czasie $T$, wliczając bieżącą rundę. Strategia PA jest funkcją o wykresie definiowalnym w arytmetyce Presburgera na parach konfiguracji, wybierającą stronę i jedną z reguł skończonej gramatyki.

## Pierwszy składnik i jego czas

Bierzemy czterotypową gramatykę $G_1$ z [hierarchii, przypadek $m=1$](hierarchia.tex). Cicho można skasować $A$ oraz przekształcić każdy z typów $B,C,D$ w $A$. Wszystkie widoczne reguły są następujące.

| Etykieta | Reguły |
|---|---|
| $a$ | $A\to C$, $C\to2C$, $D\to D+C$ |
| $r$ | $C\to B$, $B\to2B$ |
| $p$ | $B\to2D$ |
| $y$ | $D\to B$ |
| $b_U$ | $U\to A$ dla $U\in\{B,C,D\}$, z osobną etykietą dla każdego $U$ |

Dodajemy typ $H$ o dokładnie dwóch regułach $H\xrightarrow{\tau}H+A$ oraz $H\xrightarrow{\tau}0$. Definiujemy $a(n)=T(H,nA)$.

**PROVED.** Dla każdego $n\ge0$ zachodzi $a(n)<\infty$, a asymptotycznie $a(n)=\Theta(2^n)$.

**Dowód skończoności.** Spoiler silnie generuje $n+1$ kopii $A$ po lewej i kasuje $H$. Po tych $n+2$ rundach po prawej pozostaje $iA$, gdzie $0\le i\le n$. Dla $n\ge1$ ze stanu $(n+1)A$ można wykonać ustalony [widoczny ślad $W_n$](../lemmas/baza-i-ranga-005.md) niemożliwy z $nA$. Ślad jest niemożliwy także z $iA$, ponieważ $nA$ może cicho dojść do $iA$. Spoiler gra kroki ustalonej skończonej silnej realizacji śladu. Wszystkie odpowiedzi na te kroki złożyłyby się na słabą realizację tego samego słowa po prawej. W podanej realizacji $W_n$ z większej strony wszystkie kroki są widoczne i silne. Ponieważ $|W_n|=4\cdot 2^n-3-n$, dostajemy $a(n)\le n+2+|W_n|=4\cdot 2^n-1$ dla $n\ge1$. Dla $n=0$ wystarcza z $A$ reguła o etykiecie $a$.

**Dowód dolnej granicy.** Niech $R_h$ oznacza relację przetrwania $h$ rund gry L. Jest to równoważność oraz kongruencja względem dodawania konfiguracji. Istotnie, jest to aproksymant silnej bisymulacji na systemie słabych kroków. Równoważność wynika indukcyjnie ze składania odpowiedzi. Dla kongruencji rozkładamy słaby krok sumy na słabe kroki składników, z co najwyżej jednym krokiem widocznym. W składniku dodanym po obu stronach powtarzamy jego część ścieżki, a w porównywanych składnikach korzystamy z hipotezy o $R_h$ i łączymy cele za pomocą indukcji dla $R_{h-1}$.

Stosujemy [lemat o stabilizacji potęg dla generatora $H$](generatory.tex). Dla kompletności sprawdzamy w tej gramatyce jego implikację dla każdego $h\in\mathbb N$,

$$ nA\ R_h\ (n+1)A \quad\Longrightarrow\quad H\ R_h\ nA. $$

Dla $h=0$ jest to natychmiastowe. Załóżmy tezę dla $h-1$. Z wykładniczej dolnej granicy na liczbę rund L w $G_1$ wynika istnienie $t$ spełniającego $tA\ R_{h-1}\ (t+1)A$. Stąd $H\ R_{h-1}\ tA$. Rozszerzenie gramatyki zachowuje aproksymanty pomiędzy starymi konfiguracjami, bo żadna z nich nie osiąga nowych typów.

Ustalmy $n$ spełniające przesłankę dla $h$. Przez kongruencję i przechodniość $nA\ R_h\ mA$ dla wszystkich $m\ge n$. Każdy słaby atak z $nA$ można skopiować z $H$, najpierw produkując $nA$ i kasując $H$. W przeciwnym kierunku rozważmy dowolny słaby atak z $H$ o etykiecie $\ell$. Jego cel ma postać $q$ albo $H+q$, gdzie $q$ jest słabym $\ell$-następnikiem pewnego $jA$. Rzeczywiście, w skończonej ścieżce zliczamy wszystkie kroki $H\to H+A$, przesuwamy je na początek i rzutujemy resztę na potomków $j$ utworzonych tokenów. Wszystkie kroki $H$ są ciche, więc przy $\ell=\tau$ rzut może być pusty.

W pierwszym przypadku z $mA$, $m\ge\max(n,j)$, można cicho skasować nadmiar i wykonać słaby krok do $q$. W drugim, dla $m\ge\max(n,j+t)$, można tak samo wykonać krok do $q+tA$, pozostawiając $t$ tokenów w spokoju. Wtedy $q+tA\ R_{h-1}\ q+H$. Używając $mA\ R_h\ nA$, przenosimy odpowiedź do $nA$, a przechodniość $R_{h-1}$ daje wymagane porównanie celów. Kończy to indukcję. Zresztą odwrotna implikacja także zachodzi, bo $H$ i $H+A$ są wzajemnie cicho osiągalne, a zatem słabo bisymilarne. Gdy $H\ R_h\ nA$, kongruencja daje $H+A\ R_h\ (n+1)A$.

W $G_1$ minimalny gwarantowany czas wygranej L z $((n+1)A,nA)$ ma rząd $\Theta(2^n)$ na mocy [dowodu dla pierwszej grupy](hierarchia.tex). Duplikator może więc przetrwać wykładniczo wiele rund L również z $(H,nA)$, a każdy silny atak dopuszczalny w S jest dopuszczalny w L. To daje żądaną dolną granicę. ∎

## Drugi składnik i wybór ruchu

Wprowadzamy dwa typy $F,Z$ z jedynymi regułami $F\xrightarrow c F$ oraz $Z\xrightarrow c0$, gdzie $c$ jest świeżą etykietą. W drugim składniku $T(F,mZ)=m+1$. Pozycje, z których będziemy wymagać optymalności, to

$$P(n,m)=(H+F,\ nA+mZ), \qquad n,m\ge0.$$

**PROVED.** $T(P(n,m))=\min(a(n),m+1)$. Przy $a(n)<m+1$ każdy najszybszy atak pochodzi z pierwszego składnika. Przy $m+1<a(n)$ każdy najszybszy atak ma etykietę $c$.

**Dowód.** Rozumowanie o minimum działa również w dalszych pozycjach otrzymanych z obu składników. Spoiler może grać wyłącznie w jednym z nich. Rzut odpowiedzi na ten składnik jest legalną słabą odpowiedzią na wybrany atak. Przy ataku $c$ Duplikator może ponadto wykonać kroki ciche w pierwszym składniku. Przy ataku pierwszego składnika żaden krok cichy nie zmienia $F,Z$. Zatem strategia na wybranym rzucie daje to samo górne ograniczenie na sumie. Dla przeciwnej nierówności, jeśli oba rzuty przetrwają $h$ rund, Duplikator używa osobno ich strategii przetrwania $h$ rund. Odpowiada wyłącznie na zaatakowanym rzucie i nie porusza drugiego. Każdy silny atak należy do dokładnie jednego składnika i każdy rzut jest atakowany najwyżej $h$ razy. Oba argumenty działają dla ataku z dowolnej strony i dla etykiety $\tau$.

Jeśli $a(n)<m+1$, to $m\ge a(n)\ge1$. Na każdy atak $c$ można odpowiedzieć bez zmiany pierwszego składnika, pozostawiając $(F,(m-1)Z)$ w drugim. Z nowej pary Duplikator przetrwa $a(n)-1$ dalszych rund, więc Spoiler utracił możliwość wygrania w $a(n)$ rund łącznie. Jeżeli $m+1<a(n)$, każdy atak w pierwszym składniku ma odpowiedź z czasem kontynuacji co najmniej $a(n)-1$ na tym rzucie. W przeciwnym razie ten atak gwarantowałby wygraną na nim w najwyżej $a(n)-1$ rund. Wybieramy taką odpowiedź, zachowując drugi składnik, którego czas nadal wynosi $m+1\le a(n)-1$. Znowu pierwszy ruch kosztuje ściśle więcej niż minimum. ∎

**PROVED.** Nie istnieje funkcja PA wybierająca najszybszy pierwszy ruch równocześnie na wszystkich $P(n,m)$. Wystarczy nawet żądać od niej wyboru właściwego składnika przy nierówności ostrej.

**Dowód.** Gdyby selektor był PA, zbiór $E$ par $(n,m)$, dla których wybiera pierwszy składnik, byłby PA. Zawierałby wszystkie $m\ge a(n)$ i nie zawierałby żadnego $m<a(n)-1$ w przekroju o danym $n$. Zatem funkcja $f(n)=\min\{m:(n,m)\in E\}$ byłaby całkowita i PA, a ponadto $a(n)-1\le f(n)\le a(n)$. Jednoargumentowa funkcja PA rośnie co najwyżej liniowo. Wynika to wprost z półliniowości jej wykresu: w każdym zbiorze liniowym wykresu okres z pierwszą współrzędną zero ma również drugą współrzędną zero, a nachylenia skończenie wielu pozostałych okresów mają wspólną skończoną górną granicę. To przeczy wykładniczej dolnej granicy dla $a(n)$. ∎

## Jeden korzeń i zakres wniosku

Wprowadzamy typy $X,J$, świeżą etykietę $s$ i dokładnie następujące reguły z nowymi lewymi stronami.

$$X\xrightarrow{\tau} J,\qquad X\xrightarrow{s} H+F,\qquad
J\xrightarrow{\tau} J+A,\qquad J\xrightarrow{\tau} J+Z,\qquad J\xrightarrow{s}0.$$

**PROVED.** Z korzenia $(X,J)$ każdy wygrywający Spoiler w wariancie S otwiera lewym $s$. Zbiór odpowiedzi na to otwarcie daje dokładnie wszystkie $P(n,m)$. Istnieje wygrywająca strategia pozycyjna PA z tego korzenia.

**Dowód.** Na każdy silny atak z prawej lewa strona przechodzi cicho z $X$ do $J$, po czym kopiuje atak do identycznego stanu. Na lewy atak $X\xrightarrow\tau J$ prawa strona odpowiada bezruchem, także do identycznej pary. Na pozostały lewy atak $s$ Duplikator z $J$ może przed jedynym $s$ wytworzyć dowolnie wiele $A,Z$, a potem jedynie kasować $A$ cicho. Wszystkie $nA+mZ$ są osiągalne. Nie ma innych celów odpowiedzi, gdyż po pierwszym $s$ nie pozostaje $J$, a żadna z wygenerowanych kopii $A,Z$ nie może wykonać $s$. Po takim otwarciu Spoiler zawsze może grać lewym $F\xrightarrow c F$. Odpowiedź za każdym razem zużywa jeden z $m$ prawych tokenów $Z$, mimo dowolnych kroków cichych po prawej. Strategię „otwórz lewym $s$, potem graj lewym $c$” określają dwa przypadki PA na osiągalnej dziedzinie. ∎

Zatem **dla każdej** wygrywającej strategii pozycyjnej PA z tej jednej pary **istnieje** legalna odpowiedź na wymuszone pierwsze posunięcie, po której już następny wybór tej strategii jest wolniejszy od optymalnego. Różnica może być dowolnie duża w czasie samej strategii grającej wyłącznie lewym $c$, przez ustalenie $n$ i zwiększanie $m$. Przy dowolnej strategii dowiedliśmy powyżej jedynie ścisłej różnicy.

**PROVED — poziom korzenia.** W [konwencji projektu](../../KNOWLEDGE/01_DEFINITIONS.md) zachodzi $e_{\rm S}(X,J)=\omega$. Dla każdego skończonego $h$ Duplikator w odpowiedzi na wymuszone $s$ może dobrać $n,m$ tak, by $a(n),m+1>h$, i przetrwać jeszcze $h$ rund. Każdy inny atak z korzenia może wyrównać obie strony. Zatem $(X,J)\in R^{\rm S}_\omega$. Jednak wszystkie pary po lewym $s$ mają skończony czas, więc żadna nie należy do $R^{\rm S}_\omega$. Stąd $(X,J)\notin R^{\rm S}_{\omega+1}$. Strategia PA „po $s$ zawsze lewe $c$” ma w korzeniu wysokość dokładnie $\omega$, bo po wyborze $m$ wystarcza $m+1$ rund i Duplikator może wymusić dokładnie tyle, a $m$ jest dowolne. Zatem już ta prosta strategia osiąga optymalną wysokość drzewa w korzeniu.

**Intuicja.** Przy $m=0$ natychmiast wygrywa lewe $c$. Przy tym samym $n$ i $m=4\cdot2^n$ dla $n\ge1$ trzeba dla optymalności zacząć w pierwszym składniku. W obu przypadkach ciąg lewych $c$ prowadzi do wygranej. Zmienia się liczba rund, które Duplikator może uzyskać po pierwszym wyborze Spoilera.

**OPEN.** Czy z jakiejś jednej pary w zwykłej słabej bisymulacji BPP Spoiler wygrywa, ale nie ma żadnej wygrywającej strategii pozycyjnej PA? W skonstruowanej gramatyce nieoptymalny wybór może opóźniać rozstrzygnięcie dowolnie długo w różnych partiach, ale każda partia stale atakująca $F$ kończy się. Aby obalić wygrywalność danego selektora, wystarczy, że Duplikator po jego ataku może doprowadzić do pary bisymilarnej lub grać bez końca. Jeśli selektor we wszystkich osiągalnych pozycjach gwarantuje nierównoważność po każdej odpowiedzi, trzeba przeciw niemu wykazać istnienie jednej nieskończonej partii. Powyższy próg dotyczy gry S i nie rozszerza bez osobnego dowodu obowiązku najszybszego pierwszego ruchu na grę L.

## Jedna dodatkowa reguła zabezpiecza wybór przy słabych atakach

**Cel.** Wykluczyć wspólną optymalność po pierwszych odpowiedziach także wtedy, gdy Spoiler otwiera słabym atakiem i może sam dobrać cichy sufiks. W pierwotnej gramatyce L pozwala otworzyć lewym $X\Rightarrow_s F$, kasując $H$. Przeciw $nA+mZ$ dla $n>0$ prawy atak $a$ natychmiast wygrywa, a dla $n=0$ powtarzanie lewego $c$ jest optymalne. Ta sama strategia PA osiąga więc optimum w każdej podgrze po tym konkretnym otwarciu.

**PROVED — jedna gramatyka dla obu wariantów.** Dodajemy do powyższych produkcji tylko
$$ J\xrightarrow{s}F. $$
W każdym z wariantów S i L istnieje wygrywająca strategia pozycyjna PA z $(X,J)$. W każdym z nich każda wygrywająca strategia pozycyjna PA ma legalną odpowiedź na swoje pierwsze posunięcie, po której jej następny ruch jest ściśle wolniejszy od optymalnego w tej podgrze.

**Wymuszenie otwarcia.** W S jedyny wygrywający kandydat to nadal lewe $X\xrightarrow{s}H+F$. W L każdy prawy atak i każdy lewy atak, którego wykonanie zaczęło się od $X\xrightarrow\tau J$, można dopasować do identycznego celu. Lewy cichy postój pozwala odtworzyć pozycję. Każdy pozostały lewy atak musi zacząć się silnym $s$ do $H+F$. Po cichym sufiksie cel ma postać $H+jA+F$ lub $jA+F$. Cel drugiej postaci Duplikator kopiuje, generując $jA$ z $J$ i używając nowej reguły. Pozostaje pierwsza postać, gdzie liczba $j$ jest ustalona przez strategię na pojedynczym korzeniu. W obu wariantach możliwe odpowiedzi to wszystkie $nA+mZ$ oraz $F+nA+mZ$, $n,m\ge0$.

**Wygrana pozycyjną strategią PA.** W obu wariantach Spoiler może otworzyć silnym lewym $s$ do $H+F$. Gdy po prawej brakuje $F$, gra wyłącznie lewym $c$ i wygrywa po najwyżej $m+1$ rundach. Gdy po prawej jest $F$, gra wyłącznie w pierwszym składniku. Dopóki ma $H$ i po jego stronie liczba $A$ nie przekracza prawej, silnie produkuje po jednym $A$; następnie silnie kasuje $H$. W tym czasie po prawej liczba $A$ jedynie maleje lub zostaje bez zmiany. Zostaje para $iA,kA$ z $i>k$ i na jej rzut stosujemy pozycyjną strategię PA z wyższych liczników i dolnego zapasu dla $G_1$ (instrukcje §4 [hierarchii](hierarchia.tex)). Żaden atak w pierwszym składniku ani cicha odpowiedź nie zmienia $F,Z$. Wszystkie warunki wyboru dają funkcję PA, a stosowanie wyłącznie silnych ruchów dowodzi wygranej także w L.

**Koszt w L.** Niech $b(n)=T_{\rm L}(H,nA)$; liczymy również rundę bez odpowiedzi. Wykazana wyżej równoważność
$$H\ R_h^{\rm L}\ nA \quad\Longleftrightarrow\quad nA\ R_h^{\rm L}\ (n+1)A$$
daje $b(n)=\Theta(2^n)$. Dla każdego $j$ stany $H+jA$ i $H$ są wzajemnie cicho osiągalne, więc są w tej samej klasie na wszystkich poziomach L. Dla każdej z obowiązkowo dostępnych odpowiedzi bez $F$ dostajemy
$$ T_{\rm L}(H+jA+F,\ nA+mZ)=\min(b(n),m+1).$$
Górną granicę uzyskuje się grając w wybranym składniku. Dla dolnej granicy stosujemy indukcję po liczbie rund $h$: jeśli obie pary rzutów należą do $R_h^{\rm L}$ w swoich podgramatykach, to suma par należy do $R_h^{\rm L}$. Słaby atak na sumie rozkładamy na dwa rzuty, z których co najwyżej jeden ma widoczny krok. W drugim gracz może równocześnie wykonać niepuste $\tau^*$. Każdy rzut jest słabym atakiem we własnej podgramatyce, również jeśli jest postojem. Na każdy dostajemy odpowiedź zachowującą $R_{h-1}^{\rm L}$. Można je złożyć do jednego słabego ruchu o żądanej etykiecie, bo spośród obu odpowiedzi co najwyżej jedna ma krok widoczny. Stosujemy hipotezę indukcyjną do sumy wyników.

**Która etykieta jest konieczna w L.** Jeśli $m+1<b(n)$, każdy atak inny niż $c$ pozostawia drugi składnik bez zmiany. W pierwszym Duplikator może zachować co najmniej $b(n)-2$ dalszych rund, a w drugim $m$ rund. Ponieważ $b(n)-2\ge m$, pozostanie przynajmniej $m$ rund skutecznej obrony po pierwszej odpowiedzi. Taki atak nie daje więc wygranej w $m+1$ rund.

Niech teraz $b(n)<m+1$ i $h=b(n)-1$. W szczególności $m\ge b(n)$ i po jednej odpowiedzi na $c$ drugi składnik nadal może przetrwać $h$ dalszych rund. Na prawy słaby atak $c$, który pozostawia $iA$ przy $i\le n$, lewa strona może skopiować pierwszy składnik dokładnie, generując lub kasując $A$ i usuwając $H$. Po lewym słabym $c$ pierwszy składnik celu to $H+tA$ lub $tA$. W pierwszym przypadku prawo pozostawia $nA$ i w wyniku ma $H+tA\ R_h^{\rm L}\ nA$. W drugim, dla $t\le n$, prawo kopiuje $tA$ dokładnie. Dla $t>n$ zostawia $nA$. Z $nA\ R_h^{\rm L}\ (n+1)A$, kongruencji i przechodniości wynika $nA\ R_h^{\rm L}\ tA$. Zatem po każdej z dwóch orientacji $c$ Duplikator ma jedną odpowiedź, po której obie pary rzutów przetrwają $h$ dalszych rund. To wyklucza zwycięstwo w $b(n)$ rund łącznie.

Otrzymujemy zatem dokładnie ten sam argument o minimum przekroju zbioru PA co w S, z $b(n)$ zamiast $a(n)$ i testem „etykieta różna od $c$” zamiast testu źródła reguły. Stały $j$ pozwala podstawić całą rodzinę par do formuły strategii. W S argument z poprzednich sekcji pozostaje w mocy: stara rodzina odpowiedzi $nA+mZ$ nadal występuje w całości, a z podgier nie można już dojść do $X,J$ i do nowej reguły.

**Zakres.** W obu wariantach dodanie $J\xrightarrow{s}F$ eliminuje wcześniejszą strategię wygrywającą przez stale powtarzane $c$. Po odpowiedzi z $F$ temu planowi Duplikator może odpowiadać bez końca własnym $F\xrightarrow c F$. Opisana strategia zmienia składnik na podstawie obecności prawego $F$ i pozostaje PA. Nadal otwarte jest wykluczenie każdej wygrywającej strategii PA.

**PROVED — wielkość straty w S.** W podgrach bez prawego $F$ każda strategia PA traci w najgorszym przypadku co najmniej stały, zależny od niej ułamek czasu optymalnego dla każdego dostatecznie dużego $n$ i pewnego $m$. Dolna granica wykorzystuje jedynie wspólną dla obu gramatyk rodzinę odpowiedzi $nA+mZ$. [Dowód ilościowy i wykonalne budżety czasu](czas-strategii-dwoch-skladnikow.md)
