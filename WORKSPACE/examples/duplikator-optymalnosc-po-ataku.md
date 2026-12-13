# Duplikator: osiągane maksimum po ataku bez wspólnego selektora PA

**Status — PROVED dla rodziny wyzwań opisanej poniżej.** Konstrukcję opracował Kuhn, niezależnie sprawdził Hubble, a następnie ponownie skontrolował główny badacz. Zakres kontroli obejmuje listę wszystkich odpowiedzi, obie gry i strony ataku, wykładniczy próg, argument PA oraz wymuszony prefiks z jednego korzenia. Nie jest to weryfikacja formalna. Pełne istnienie strategii optymalnej po każdym innym osiągalnym ataku pozostaje w tej nocie **OPEN**. [Protokół kontroli](../logs/optymalnosc-i-gestosc-duplikatora.md)

**Twierdzenie — PROVED.** Istnieje jedna skończona gramatyka zwykłej BPP i jeden korzeń, z którego, przeciw każdej strategii Duplikatora, Spoiler może doprowadzić do dowolnego wyzwania wskazanej rodziny. Każde takie wyzwanie ma skończone, osiągane maksimum wartości dalszej gry i wszystkie jego odpowiedzi prowadzą do par nierównoważnych. W każdym z wariantów S i L żadna pozycyjna strategia PA nie maksymalizuje odpowiedzi na wszystkie te wyzwania.

## 1. Gra, wartość i pełna gramatyka

**Definicje.** Konfiguracje są skończonymi multizbiorami. Reguła przepisuje jeden token. W S Spoiler wykonuje krok silny, w L słaby; może atakować z dowolnej strony. Duplikator zawsze odpowiada słabo. Dla widocznego $a$ ruch słaby ma postać $\tau^*a\tau^*$, a dla $\tau$ jest dowolnym $\tau^*$, także pustym. Strategia PA wybiera koniec odpowiedzi na podstawie aktualnej uporządkowanej pary, strony, etykiety i celu ataku; jej graf jest definiowalny w arytmetyce Presburgera.

$T_V(u,v)$ oznacza najmniejszą skończoną liczbę rund, w której Spoiler może zagwarantować niedopasowanie, wliczając ostatnią rundę, dla $V\in\{\mathrm S,\mathrm L\}$. Gdy ta liczba istnieje, optymalna gwarancja skutecznej obrony Duplikatora wynosi $T_V(u,v)-1$. Maksymalizacja jednej z tych wielkości jest równoważna maksymalizacji drugiej. $R_h^V$ oznacza pary, z których Duplikator może przetrwać $h$ rund przeciw wszystkim atakom; $R_0^V$ zawiera wszystkie pary.

**Definicja gramatyki.** Rdzeń $G_1$ ma cztery typy $A,B,C,D$ i dokładnie następujące reguły:

| Etykieta | Reguły |
|---|---|
| $\tau$ | $A\to0$, $B\to A$, $C\to A$, $D\to A$ |
| $a$ | $A\to C$, $C\to2C$, $D\to D+C$ |
| $r$ | $C\to B$, $B\to2B$ |
| $p$ | $B\to2D$ |
| $y$ | $D\to B$ |
| $b_B,b_C,b_D$ | odpowiednio $B\to A$, $C\to A$, $D\to A$ |

Jest to przypadek $m=1$ z [hierarchii](hierarchia.tex). Dodajemy:

$$
H\xrightarrow\tau H+A\mid0,\qquad
F\xrightarrow cF,\qquad Z\xrightarrow c0,
$$

$$
P\xrightarrow sH+F,\qquad Q\xrightarrow sH\mid F,
$$

$$
P_0\xrightarrow gP,\qquad
Q_0\xrightarrow\tau Q_0+A\mid Q_0+Z,\qquad
Q_0\xrightarrow gQ.
$$

Litery $c,s,g$ są świeże i różne. Nie ma innych reguł. W szczególności $F,Z,P,P_0,Q$ nie mają reguł cichych. Korzeniem jest $(P_0,Q_0)$. Nie dołączamy typów $X,J$ ani ich otwarcia ze starszego przykładu.

## 2. Wykładnicza wartość pierwszego składnika

**PROVED — wynik wejściowy z pełnym dowodem w źródłach.** Dla każdego $i\ge0$ i obu wariantów gry

$$
a_V(i):=T_V(H,iA)<\infty,\qquad a_V(i)=\Theta(2^i).
$$

Źródło: [pierwszy składnik oraz rozszerzenie do L](wybor-optymalnego-skladnika.md), oparte na [czterotypowej hierarchii, §§5–6](hierarchia.tex) i [słowie odróżniającym](../lemmas/baza-i-ranga-005.md). Dodane tu reguły nie zmieniają zachowania starych konfiguracji: żaden stary typ nie produkuje nowych sterowników ani $F,Z$.

Istotne elementy zależności: w $G_1$ pary $((i+1)A,iA)$ mają wykładniczy czas także przeciw atakom z obu stron w L. Dla każdego skończonego $h$ zachodzi

$$
nA\ R_h^{\rm L}\ (n+1)A
\quad\Longleftrightarrow\quad
H\ R_h^{\rm L}\ nA.
$$

Dowód w przywołanej nocie wykorzystuje kongruencję i przechodniość $R_h^{\rm L}$ oraz rozkład słabego ataku z $H$ na generowanie skończonego zapasu i ruch jego potomków; obejmuje także zachowanie $H$ w celu. Daje to dolną granicę w L, a więc również w S. Dla górnej granicy w S Spoiler generuje $i+1$ kopii $A$, usuwa $H$ i wykonuje słowo odróżniające niemożliwe z żadnego $jA$, $j\le i$. Dla $i\ge1$ wystarcza $4\cdot2^i-1$ rund; przypadek $i=0$ też jest skończony. Nie wykorzystujemy niezaudytowanego wzoru na dokładne $a_{\rm S}(i)$.

**Definicja i PROVED.** Ustalmy

$$
M_V(n)=\max_{0\le i\le n}a_V(i).
$$

To maksimum skończonego zbioru liczb naturalnych, a $M_V(n)=\Theta(2^n)$. Dolną granicę daje $a_V(n)$, górną wspólne oszacowanie $a_V(i)\le C2^i$. Nie zakładamy monotoniczności $a_V$.

## 3. Wyzwanie i wszystkie legalne odpowiedzi

**Definicja rodziny.** Dla $n,m\ge0$ bierzemy parę

$$
x_{n,m}=(P,Q+nA+mZ)
$$

i ustalony lewy silny atak $P\xrightarrow sH+F$. Jest on legalny również w L; jego cel jest dokładnie $H+F$.

**PROVED — pełna lista końców słabych odpowiedzi.** Z $Q+nA+mZ$ po $s$ można otrzymać dokładnie:

$$
F+iA+mZ\quad(0\le i\le n),\qquad
H+jA+mZ\quad(j\ge0),\qquad
jA+mZ\quad(j\ge0).
$$

**Dowód.** Cichy prefiks może tylko skasować część $A$. Jedyny widoczny krok $s$ musi przepisać $Q$. Przy wyborze $F$ cichy sufiks może dalej tylko kasować $A$, co daje pierwszą rodzinę. Przy wyborze $H$ można wygenerować dowolnie wiele $A$, kasować je i ewentualnie usunąć $H$, co daje dwie pozostałe rodziny. Każdy podany koniec jest osiągalny. Ciche kroki nie zmieniają $Z$ i nie wytwarzają $B,C,D$; po $s$ nie pozostaje $Q$. ∎

## 4. Wartości po odpowiedzi: obie strony i słabe sufiksy

**PROVED — wszystkie poniższe równości i nierówność, osobno dla S i L.**

| Koniec odpowiedzi $z$ | $T_V(H+F,z)$ |
|---|---:|
| $F+iA+mZ$, $0\le i\le n$ | $a_V(i)$ |
| $H+jA+mZ$, $j\ge0$ | $m+1$ |
| $jA+mZ$, $j\ge0$ | $\le m+1$ |

**Argument składania obron.** Rdzeń z $H$ i składnik $F,Z$ mają rozłączne alfabety widoczne. Jeżeli obie pary rzutów należą do $R_h^V$, ich suma również należy do $R_h^V$. W S silny atak zmienia jeden składnik; na nim używamy obrony, a drugi zachowujemy. W L cały atak, łącznie z cichym prefiksem i sufiksem, rozkładamy na dwa słabe rzuty. Najwyżej jeden ma krok widoczny, drugi może być niepustym $\tau^*$. Obie obrony prowadzą do $R_{h-1}^{\rm L}$ i składają się w jedną legalną słabą odpowiedź. Indukcja po $h$ działa dla obu stron ataku. Odwrotnie, ataki wyłącznie w jednym składniku zachowują jego górne ograniczenie: rzut każdej odpowiedzi jest legalną odpowiedzią w tym składniku.

**Pierwszy wiersz.** $F$ i $F+mZ$ są silnie bisymilarne: każdy ruch ma etykietę $c$, a każdy cel nadal zawiera $F$. Zatem dolną granicę $a_V(i)$ daje składanie obron, a górną atakowanie wyłącznie pary $H,iA$. Ciche ruchy nie zmieniają $F,Z$; nie pojawia się dodatkowa odpowiedź na literę rdzenia.

**Drugi wiersz.** $H$ i $H+jA$ są wzajemnie cicho osiągalne, a więc słabo bisymilarne. Obronę bez końca tego rzutu można składać z obroną $F,mZ$, której czas wynosi dokładnie $m+1$. Górną granicę daje $m+1$ lewych silnych ataków $c$. Każda udana odpowiedź zużywa jeden $Z$, niezależnie od cichych zmian rdzenia. Te silne ataki są legalne także w L.

**Trzeci wiersz.** Ta sama seria lewych $c$ daje górną granicę $m+1$ niezależnie od $j$. Nie potrzebujemy dokładnej wartości tego wiersza. ∎

**PROVED — skończone, osiągane maksimum.** Z tabeli i pełnej listy odpowiedzi wynika

$$
\boxed{\max_{Q+nA+mZ\Rightarrow_s z}T_V(H+F,z)
=\max\{M_V(n),m+1\}.}
$$

$M_V(n)$ osiąga odpowiedź z $F$ dla pewnego $i\le n$, a $m+1$ osiąga np. odpowiedź $H+mZ$. Wszystkie cele mają skończone $T_V$, więc żadna odpowiedź nie jest zwycięska dla Duplikatora. Również $x_{n,m}$ jest nierównoważna: wskazany atak zapewnia Spoilerowi wygraną w najwyżej $1+\max\{M_V(n),m+1\}$ rundach. Nie ma tu nieosiąganego supremum $\omega$.

## 5. Obecność $F$ wymusza niepresburgerowski próg

**PROVED.** Nie istnieje jeden selektor PA maksymalizujący wartości po wszystkich wskazanych wyzwaniach, dla żadnego z wariantów S i L.

**Dowód.** Ustalmy wariant $V$. Gdy $M_V(n)>m+1$, każda optymalna odpowiedź zawiera $F$. Gdy $M_V(n)<m+1$, żadna optymalna odpowiedź nie zawiera $F$. Przy równości wolno wybrać dowolny maksymalizator.

Gdyby selektor był PA, podstawienie do jego grafu wejścia

$$
(P,\ Q+nA+mZ,\ \text{lewa},\ s,\ H+F)
$$

i projekcja po końcu odpowiedzi z warunkiem $\#F=0$ dawałyby zbiór PA

$$
E=\{(n,m):\text{wybrana odpowiedź nie zawiera }F\}.
$$

Każdy przekrój jest niepusty: $m=M_V(n)$ wymusza brak $F$. Jego minimum

$$
f(n)=\min\{m:(n,m)\in E\}
$$

jest więc całkowitą funkcją PA i spełnia

$$
M_V(n)-1\le f(n)\le M_V(n).
$$

Każda naturalna funkcja PA jednej zmiennej jest ograniczona liniowo. Rzeczywiście, w semiliniowym rozkładzie jej grafu okres z zerowym przyrostem wejścia ma zerowy przyrost wyjścia przez jednowartościowość. Ilorazy przyrostu wyjścia do dodatniego przyrostu wejścia pozostałych, skończenie wielu okresów mają wspólną granicę; stałe baz także można ograniczyć wspólnie. Stąd $f(n)\le C(n+1)$, sprzecznie z $M_V(n)=\Theta(2^n)$. ∎

Argument odczytuje wyłącznie obecność $F$ w **końcu** odpowiedzi. Nie wymaga kodowania ścieżki ani jednoznacznego wyboru przy remisie.

## 6. Wymuszona osiągalność całej rodziny z jednego korzenia

**PROVED.** Dla każdych $n,m\ge0$ Spoiler z $(P_0,Q_0)$ może wymusić dokładnie $x_{n,m}$, a następnie wskazane wyzwanie, niezależnie od strategii Duplikatora.

**Dowód.** Spoiler wykonuje z prawej $n$ silnych kroków $Q_0\xrightarrow\tau Q_0+A$ oraz $m$ silnych kroków $Q_0\xrightarrow\tau Q_0+Z$. Na każdy z nich jedyną słabą odpowiedzią z $P_0$ jest pusty ruch cichy. Następnie wykonuje prawy silny krok $Q_0\xrightarrow gQ$, zachowując wszystkie wygenerowane tokeny. Jedyną lewą odpowiedzią jest $P_0\xrightarrow gP$: ani $P_0$, ani $P$ nie dopuszcza dodatkowych kroków cichych. Otrzymujemy $(P,Q+nA+mZ)$. Teraz Spoiler atakuje z lewej przez $s$ do $H+F$.

Cały prefiks używa wyłącznie silnych ataków, więc działa w S i L. Legalne słabe odpowiedzi podczas prefiksu są jednoznaczne, a po końcowym $s$ są dokładnie opisane w §3. W konsekwencji strategia PA określona na wszystkich wyzwaniach osiąganych przy niej z tego korzenia musi obejmować całą rodzinę z §5. ∎

Prefiks nie musi być optymalną grą Spoilera. Jest to istotna część zakresu: wymaganie maksymalizacji po każdym osiągalnym ataku obejmuje również nieoptymalne ruchy przeciwnika. Sam korzeń ma skończony czas: w S wystarcza prawe wytworzenie $Z$ i jego odczyt $c$, na który $P_0$ nie odpowie; w L te kroki składają się w jeden słaby atak $c$.

## 7. Zakres, D7 i pozostawiona luka

**PROVED — dokładny wniosek.** Żadna strategia PA nie maksymalizuje wszystkich wyzwań tej rodziny, choć każde ma osiągane skończone maksimum. Dotyczy to jednego korzenia, obu wariantów gry i par przegrywających Duplikatora. Jest to nowy argument o jego odpowiedziach, nie automatyczne przeniesienie wcześniejszego wyniku o wyborze ataku przez Spoilera.

**OPEN — poza zakresem udowodnionej rodziny.** Czy z tego korzenia istnieje jedna, niekoniecznie PA, strategia optymalna po **każdym** osiągalnym ataku, także poza wskazaną rodziną? Nie stwierdzamy tego w tej nocie. Nawet dowód, że każda osiągalna para jest bisymilarna albo ma skończone $T_V$, nie wystarcza: po nieoptymalnym ataku ze skończonej pary zbiór wartości odpowiedzi może nadal mieć nieosiągane supremum. Potrzebny byłby osobny argument osiągania maksimum dla wszystkich takich wyzwań oraz zgodności wyborów w jednej strategii.

**Rozdzielenie twierdzeń — decyzja metodologiczna.** [D7, §6](../lemmas/strategie-duplikatora-pa.md) zachowuje osiągalne gwarancje od jednej ustalonej pary i zapewnia strategię PA, jeśli optimum w tym lokalnym sensie istnieje. Nie wymaga jednoczesnej maksymalizacji dalszej gry po każdym późniejszym ataku. Niniejszy wynik nie przeczy D7 i nie rozstrzyga warunkowego twierdzenia o pełnej strategii subgame-perfect przy założeniu jej istnienia. Braku PA-selektora na naszej rodzinie nie zastępujemy twierdzeniem o nieistnieniu ani istnieniu pełnej strategii optymalnej.

**Zależności i sprawdzone pułapki.** Pełne reguły $G_1$ i obustronna wykładnicza dolna granica → $a_V(i)$ → $M_V(n)$; rozłączne alfabety i pełne słabe sufiksy → tabela wartości → próg obecności $F$ → sprzeczność z liniowym wzrostem funkcji PA. Jednoznaczny prefiks daje osiągalność rodziny przeciw każdej strategii. Nie użyto monotoniczności $a_V$, dokładnego wzoru na $a_{\rm S}$, utożsamienia czasów S i L ani zamiany nieosiąganego supremum na maksimum. Nie wyprowadzamy w S równości skończonych poziomów z samej słabej bisymilarności: użyte równości czasów wynikają z obron składnikowych i osobnych górnych ograniczeń.
