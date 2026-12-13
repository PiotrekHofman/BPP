# Słaba bisymilarność z generatorem skończonych zapasów

**Cel.** Czy po usunięciu prywatnego ruchu $h$ z konstrukcji K18 wynik obliczenia po lewej może wyznaczać zwycięzcę całej gry? Rozważamy zwykłą słabą bisymulację bez warunku rozbieżności, na skończonych konfiguracjach. Obie strony mogą mieć osobne skończone gramatyki BPP nad wspólnym alfabetem. Równoważnie bierzemy ich rozłączną sumę typów i reguł.

**DISPROVED — próba usunięcia $h$.** W parze $(S+eY,J)$ z K18 lewa strona przed $s$ nie ma ani $\tau$, ani $b$. Z prawej Spoiler ma $J\Rightarrow_b J$ przez $J\xrightarrow{\tau}J+D$ i $D\xrightarrow b0$. Wygrywa w jednej rundzie L. W S najpierw produkuje $D$, co można dopasować z lewej wyłącznie postojem, a następnie gra $b$. Daje to najwyżej dwie rundy dla każdego $e$. [Pełna konstrukcja K18](drzewo-strategii-pa.md)

## Test dla dowolnej lewej gramatyki

**PROVED.** Niech $B$ będzie efektywnie zadanym zbiorem PA prawych konfiguracji zamkniętym na kroki. Niech $F$ będzie efektywnie zadanym profilem PA na konfiguracjach obu gramatyk, zachowanym przez słabą bisymilarność. Zakładamy, że równość $F$ na $B$ jest bisymulacją. Z tych danych można obliczyć jedną formułę PA określającą dokładnie $p\approx q$ dla wszystkich lewych $p$ i wszystkich $q\in B$.

Zamknięcie $B$ i warunki bisymulacji dla równości profili na $B$ można sprawdzić w PA. Zachowanie profilu na parach bisymilarnych obu gramatyk jest oddzielnym założeniem. Można wziąć $B=\operatorname{Reach}(q_0)$ dla wskazanego stanu. Relacja osiągalności po dowolnej skończonej ścieżce, także pustej, ma jednolitą formułę PA, podobnie jak relacja osiągalności z zadanymi licznościami etykiet. [Hofman i Totzke, lemat 3.6](https://arxiv.org/pdf/1208.2751#page=6)

Dla danego $p$ rozważmy relację

$$
R_p(x,y)\quad\Longleftrightarrow\quad
p\longrightarrow^*x,\quad y\in B,\quad F(x)=F(y).
$$

Test żąda $R_p(p,q)$ i obustronnego warunku bisymulacji dla $R_p$. To jedna formuła PA z wolnymi zmiennymi $p,q$. Jej spełnienie daje bisymilarność. Odwrotnie, jeśli $p\approx q$ i $q\in B$, to każdą lewą ścieżkę do $x$ można dopasować, kończąc w $y_0\in B$ o $x\approx y_0$. Każdy $y\in B$ z $F(y)=F(x)$ ma ten sam profil co $y_0$ i jest z nim bisymilarny przez założenie o $B$. Zatem $R_p$ jest dokładnie bisymilarnością na $\operatorname{Reach}(p)\times B$. Obie dziedziny są zamknięte na przejścia, więc ta relacja spełnia test. W literaturze kryteria oparte na osiągalności stosowano także do porównania z systemem skończenie stanowym. Tutaj $B$ może mieć nieskończenie wiele różnych klas bisymilarności. [Jančar, Kučera i Mayr, porównanie z systemami skończonymi](https://doi.org/10.1016/S0304-3975(00)00027-X)

## Wygrywająca strategia i ranga w dwóch współrzędnych

**PROVED.** Przyjmijmy dodatkowo, że $F$ jest skończoną listą testów dostępności słabych liter oraz kosztów wyłączenia $\kappa_c$. Koszt $\kappa_c(x)$ jest najmniejszą liczbą wystąpień widocznej litery $c$ na ścieżce z $x$ do stanu bez słabego $c$. Wszystkie etykiety są dozwolone, w tym $\tau$, i tylko $c$ ma koszt jeden. Przy braku takiej ścieżki wynikiem jest $\infty$. Na **wszystkich** nierównoważnych parach z prawą stroną w $B$ można wtedy efektywnie skonstruować jedną rangę PA do $\mathbb N^2_{\rm lex}$ i pozycyjny wybór silnych ataków, ważny w S i L. [Niezmienniczość kosztów i ich obliczanie, K9](../proof_attempts/rezerwacje.md)

Najpierw opisujemy, kiedy przy zgodnym profilu można doprowadzić do różnicy. Mówimy, że $(x,y)$ ma zły ruch, jeśli $F(x)=F(y)$ i istnieje z którejkolwiek strony słaby atak, po którym nie istnieje słaba odpowiedź dająca równe profile. Dla $y,y'\in B$ o równym profilu własność ta jest taka sama. Istotnie, $y\approx y'$. Każdy słaby ruch jednego można przenieść na drugiego z bisymilarnym celem o tym samym profilu. Działa to zarówno przy przenoszeniu ataku z prawej, jak i przy porównywaniu zbiorów odpowiedzi na lewy atak.

Niech $C$ będzie zbiorem lewych $x$, których profilu nie ma w $B$, oraz tych $x$, dla których istnieje $y\in B$ tworzący z $x$ parę ze złym ruchem. Jest to zbiór PA. Niech $d(x)$ będzie minimalną liczbą **wszystkich** silnych kroków na ścieżce po lewej z $x$ do $C$, z wartością $\infty$ przy braku ścieżki. Minimum ma graf PA dzięki osiągalności z licznikami etykiet, włącznie z $\tau$. Gdy $F(x)=F(y)$ oraz $y\in B$, zachodzi

$$
x\not\approx y\quad\Longleftrightarrow\quad d(x)<\infty .
$$

Jeżeli $x\approx y$, po każdej lewej ścieżce istnieje odpowiadający cel w $B$ bisymilarny z celem lewym. Żaden inny prawy cel o takim samym profilu nie może mieć z nim złego ruchu. Jeśli $C$ jest nieosiągalne, wszystkie pary $R_x$ spełniają obustronny warunek dopasowania nawet dla ataków słabych. Zatem $R_x$ potwierdza bisymilarność.

Dla pary z prawą stroną w $B$ bierzemy **pierwszą pasującą fazę** w tabeli. Ranga to numer fazy i podane minimum. Każde minimum ma efektywny graf PA. Długości ścieżek obejmują kroki ciche.

| Faza | Warunek i wartość drugiej współrzędnej |
|---|---|
| 0 | Strony różnią się dostępnością słabej etykiety widocznej. Wartość to najkrótszy cichy prefiks do włączonego silnego ataku taką etykietą po stronie, gdzie jest ona dostępna. Bierzemy minimum po wszystkich takich etykietach i dozwolonych orientacjach. |
| 1 | Pewien $\kappa_c$ z profilu jest różny. Bierzemy stronę o mniejszym koszcie, zawsze skończonym. Wartość to minimalna długość ścieżki realizującej ten koszt, z minimum po świadczących etykietach. |
| 2 | Z jednej strony istnieje ścieżka dodatniej długości, której widoczny ślad jest pusty albo jednoliterowy. Po każdej ścieżce odpowiedzi z tym samym śladem para celów należy do fazy 0 lub 1. Brak odpowiedzi spełnia warunek. Wartość to najmniejsza silna długość ścieżki atakującego. |
| 3 | Strony mają równe profile i $d(x)<\infty$ dla lewej konfiguracji $x$. Wartość to $d(x)$. |

W fazie 0 odtwarzamy najkrótszy prefiks. Każda cicha odpowiedź zachowuje brak słabej etykiety po drugiej stronie. Przy zerowym prefiksie silnego ataku widocznego nie da się dopasować. W fazie 1 gramy pierwszy krok optymalnej ścieżki. Jeśli zużywa koszt $w\in\{0,1\}$, minimalny koszt po stronie atakującej spada dokładnie o $w$, a po odpowiadającej jest co najmniej równy jej staremu kosztowi pomniejszonemu o $w$. Wynika to ze złożenia ścieżek i zachowania kosztu przez dopasowanie jednej litery. Nieskończony koszt pozostaje nieskończony. Różnica kosztów trwa, a sufiks świadczy o mniejszej długości. Jeśli optymalna ścieżka jest pusta, na jednej stronie $c$ jest słabo niedostępne, a na drugiej dostępne, więc obowiązuje już faza 0.

W fazie 2 Spoiler gra pierwszy silny krok najkrótszej ścieżki. Jeżeli pozostał niepusty sufiks, każda odpowiedź na ten sufiks składa się z właśnie wykonaną odpowiedzią do ścieżki o pierwotnym widocznym śladzie. Sufiks daje więc mniejszą wartość albo osiągnęliśmy wcześniejszą fazę. Jeśli sufiks jest pusty, każda udzielona odpowiedź już kończy w jednej z dwu wcześniejszych faz. Test fazy 2 jest PA dzięki ograniczeniu do najwyżej jednej widocznej litery. Wystarcza wektor liczności etykiet, aby ustalić cały widoczny ślad.

W fazie 3 musi być $d(x)>0$. Gdyby $x\in C$, równy profil ma już reprezentanta $y$, więc para ma zły ruch. Odpowiadająca mu ścieżka byłaby świadkiem fazy 2, bo różnica profili prowadzi do fazy 0 lub 1. Pusty postój nie może być takim ruchem z pary o równym profilu, gdyż przeciwnik również może stanąć. Gramy pierwszy silny krok najkrótszej lewej ścieżki do $C$. Po każdej odpowiedzi albo pojawia się różnica profili, albo nowa lewa odległość do $C$ jest mniejsza. Prawa konfiguracja nadal leży w $B$. Domyka to dowód spadku. Fazy 0–2 poświadczają wyłącznie nierównoważność, a równoważność z warunkiem $d<\infty$ zapewnia pokrycie całej deklarowanej dziedziny. Spośród silnych ataków spełniających PA-warunek spadku można wybierać pierwszy w ustalonym porządku stron i reguł.

## Generator z dowolnie wieloma licznikami

**PROVED.** Po prawej występują typy $J,U,D_1,\ldots,D_m$, $m\ge1$. Widoczne etykiety $s,a,b_1,\ldots,b_m$ są różne, a reguły mają postać

$$
J\xrightarrow{\tau}J+\sum_i v_iD_i\quad(v\in V),\qquad
J\xrightarrow{s}U,\qquad U\xrightarrow aU,\qquad D_i\xrightarrow{b_i}0 ,
$$

gdzie $V\subseteq\mathbb N^m$ jest dowolną skończoną listą. Jeden ruch generatora może dodawać zapas do kilku liczników jednocześnie. Bierzemy $B$ równe wszystkim konfiguracjom prawej gramatyki. Dla konfiguracji $jJ+uU+\sum n_iD_i$ profil jest następujący:

$$
(\kappa_s,\mathbf 1_{\text{słabo dostępne }a},\kappa_{b_1},\ldots,\kappa_{b_m})
=(j,\mathbf 1_{u>0},n_1,\ldots,n_m).
$$

Każdy z obecnych $J$ musi zniknąć przez $s$, aby wyłączyć $s$. Każdy obecny $D_i$ musi zniknąć przez $b_i$, aby wyłączyć $b_i$. Dolne granice są osiągalne: wystarczy bez cichej produkcji wykonać wszystkie $s$, a dla pomiaru $b_i$ następnie zużyć początkowe $n_i$ tokenów. Tylko obecny $U$ może dać słabe $a$. Równość prawej strony wzoru jest nawet silną bisymulacją. Przy równych $j,n_i$ można skopiować tę samą produkcję lub konsumpcję, a dowolne dodatnie liczby $U$ udostępniają tę samą pętlę. Oba twierdzenia stosują się zatem do dowolnej lewej gramatyki i wszystkich prawych konfiguracji jednocześnie. Sama równość profilu w korzeniu nie wystarcza: pojedynczy lewy typ z jedyną regułą $A\xrightarrow a0$ ma profil $U$, ale nie potrafi odpowiedzieć na drugie $a$.

**PROVED — optymalność wymiaru.** Wystarczy $m=1,V=\{1\}$. Po lewej oprócz kopii $D,U$ używamy reguł $P\xrightarrow{\tau}P+D$, $P\xrightarrow sU$, $P\xrightarrow s U+H$ i $H\xrightarrow bH$. Para $(P,J)$ ma ostatni przeżyty poziom $\omega$ w L i S. Silnym lewym $s$ do $U+H$ Spoiler zmusza Duplikatora do odpowiedzi $U+nD$ i wygrywa przez $n+1$ kolejnych ataków $b$.

Aby sprawdzić dolną granicę dla **każdego** otwarcia w L, rozważmy także $(P+iD,J+iD)$. Do specjalnego wyjścia $P\xrightarrow sU+H$ wszystkie zwykłe ruchy z obu stron można kopiować dokładnie z zamianą $P$ na $J$. Dotyczy to ruchów słabych z cichym prefiksem i sufiksem. Przy zwykłym $s$ pozostają identyczne konfiguracje. Specjalne słabe $s$ może zostawić po lewej $U+H+kD$. Dla dowolnego zadanego dalszego horyzontu $h$ prawa odpowiedź może zostawić $U+nD$ z $n\ge\max(i,h)$. Para takich celów przeżywa $h$ rund dla każdego $k$. Dowód indukcyjny: $a$ nie zmienia prawego zapasu, a na $b$ po prawej można zużyć jeden $D$, podczas gdy po lewej $H$ podtrzymuje $b$ także po ataku z prawej. Obie strony mogą cicho stanąć. Indukcja po horyzoncie dla par z $P,J$ daje wszystkie poziomy skończone w L, a więc również w S. Po specjalnym silnym otwarciu nie ma odpowiedzi przeżywającej wszystkie skończone poziomy, co daje pierwszy poziom porażki $\omega+1$. Ranga naturalna z pojedynczego korzenia dawałaby wspólne skończone ograniczenie liczby rund. Stąd minimalny wymiar gwarantowany dla tej klasy to dokładnie dwa, także bez warunku definiowalności w dolnej granicy.

**PROVED — granica profili kosztowych nawet przy jednym prawym korzeniu.** Do gramatyki $G_*$ z K17 dodajmy świeży typ $T$ z regułami $T\xrightarrow gT+X$, $T\xrightarrow t Q$ oraz $T\xrightarrow{\tau}0$, gdzie $g,t$ są świeże. Wszystkie stare reguły zostają zachowane i ze starych typów nie można wytworzyć $T$. Z jednego $T$ osiągalne są wszystkie stare $Q+nX$. Gdyby skończony profil dostępności i kosztów wyłączenia wskazany w twierdzeniu rozdzielał klasy na $B=\operatorname{Reach}(T)$, konstrukcja rangi dałaby jeden certyfikat PA na wszystkich parach $(A+Q+nX,Q+nX)$. Ograniczamy jego dziedzinę do par starych konfiguracji, w których ruchy oraz odpowiedzi nadal prowadzą do starych konfiguracji. Otrzymujemy wspólny certyfikat w starej gramatyce, sprzecznie z K17. Dotyczy to także nieefektywnego doboru skończonej listy obserwacji po zobaczeniu $G_*,T$, ponieważ każdy tak ustalony profil ma efektywny opis. [Twierdzenie o wszystkich certyfikatach na osi](brak-globalnej-rangi-006.md)

**OPEN.** Nie znamy efektywnej metody uzyskania analogicznego porównania dla dowolnej prawej gramatyki BPP. Test nie wymaga ograniczenia liczby prawych odpowiedzi, ale wymaga, by podany profil rozdzielał klasy na wybranym zamkniętym obszarze prawym. Dwie różne klasy prawe o wspólnym profilu mogą wymagać odmiennych odpowiedzi na tę samą lewą ścieżkę.
