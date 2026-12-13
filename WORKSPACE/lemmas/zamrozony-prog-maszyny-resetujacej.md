# Próg pokrycia z prywatnym odczytem i bez cichych ruchów tokenu wejściowego

**Dalszy wynik · PROVED (K21).** Wariant używający bezpośrednio tokenu K16 daje redukcję do jednej pary. Poniżej zachowujemy dowód dla tokenu bez cichych ruchów i ograniczenia pierwszej próby z takim tokenem. [Dowód przez odliczanie](odliczanie-bez-zamrazania.md)

**Cel.** W kompilacji K16 każda kopia progu `X` może cicho przejść do dolnego znacznika `A`. Chcemy przekazać próg w rodzaju tokenu, którego przed pierwszą widoczną akcją nie da się ani skasować, ani zamienić w znacznik. Poniżej rozpatrujemy zwykłą słabą bisymilarność skończonych BPP. [Pełna konstrukcja K16, tabele reguł i obrona kanoniczna](../proof_attempts/maszyny-resetujace-006.md)

**PROVED.** Z maszyny resetującej i wyróżnionego licznika można efektywnie zbudować gramatykę oraz trzy typy $A,I,D$ takie, że dla każdego $n$ zachodzi

$$
A+I+nD\not\approx I+nD
\quad\Longleftrightarrow\quad
\text{maszyna może w stanie wyjściowym pokryć próg }n.
$$

Typ $D$ nie ma żadnej produkcji cichej. Istnieje świeża widoczna litera $c$ taka, że z **każdej** konfiguracji $s$ maksymalna długość słabego śladu złożonego wyłącznie z liter $c$ wynosi dokładnie $s(D)$. W szczególności różne wartości parametru można odróżnić na skończonym poziomie L nawet przy porównaniu lewej strony jednej instancji z prawą stroną innej. Gramatyka zachowuje skończoność wszystkich zbiorów cichych pochodnych.

**Konstrukcja.** W tabeli K16 $X$ oznacza górny typ wybranego licznika, a $Q$ oznacza początkowe sterowanie odwróconego programu. Do zbioru sterowań dodajemy świeże $I$ wraz z prywatną regułą $I\xrightarrow{b_I} A$ i $I\xrightarrow\tau A$. We wszystkich starych wierszach wykorzystujemy rozszerzony zbiór sterowań i dodajemy $I$ do strażników końcowego $h$. Dodajemy nowy wiersz zgodnie z konwencją K16: baza $I\xrightarrow g Q$, strażnicy (wszystkie pozostałe sterowania) oraz $D$. Każdy strażnik $Y$ uzyskuje $Y\xrightarrow g Y+Q$. Ponadto dodajemy $D$ do strażników $h$. Jedyna pozostała reguła dla $D$ to $D\xrightarrow c X$. Etykiety $g,c,b_I$ są świeże. Nie dopisujemy dla $D$ prywatnego ruchu do $A$ ani żadnej reguły cichej. Żadna reguła nie tworzy nowej kopii $D$, a reguły strażnicze $D$ ją zachowują. Samo $c$ zużywa dokładnie jedną kopię. Stąd wynika wzór na długość śladu $c^*$.

**Dowód, od pokrycia do wygranej.** Spoiler gra z lewej $n$ razy $c$, a potem bazowe $g$. Po każdym $c$ odpowiedź musi zużyć jedną kopię $D$ i utworzyć $X$. Nie ma cichej produkcji żadnego górnego tokenu ani $D$. Jeżeli po odpowiedzi brakuje któregoś górnego tokenu względem zaplanowanej gry, powtarzamy jego prywatny odczyt z bogatszej strony. Jedynymi odpowiedziami z dokładnie przewidzianą górą są zatem te, po których liczności dolne pozostają $1,0$. Po ostatnim $c$ nie ma $D$, a jedynym sterowaniem jest $I$. Dokładna odpowiedź na $g$ musi użyć bazy i odtwarza początek K16 z progiem $nX$. Dalej działa jego wygrywająca strategia. Nowe ruchy strażnicze mają świeżą etykietę $g$, z wyjątkiem $h$ dla $D$ lub $I$, które nie mogą wystąpić w odpowiedzi na planie po bramce.

**Dowód, od wygranej do pokrycia.** W grze S stosujemy obronę kanoniczną K16 z par o wspólnych wszystkich górnych licznościach, wspólnym zapasie $D$ i różnicy jednego dolnego $A$. Po prawym ataku lewa strona kasuje nadwyżkę i kopiuje. Na lewą cichą utratę dolnego tokenu wystarcza postój. Na górną bazę przy aktywnym strażniku prawa strona odpowiada regułą strażnika i cicho zamienia zachowane źródło bazy w $A$. Ta zasada jest potrzebna dla bazy $g$ o źródle $I$, które ma wymaganą cichą regułę. Nowa baza $c$ nie ma strażników i jest kopiowana. Na dolny $h$ z aktywnym strażnikiem wystarcza jego reguła dodająca $P$, również gdy źródłem jest $D$. Pozostałe legalne zachowania to kopie jak w K16. Każde wyrównanie kończy możliwość wygranej Spoilera na tej gałęzi.

Jeżeli Spoiler wygrywa, obrona ta musi dojść do nieobsłużonego bazowego $h$. Na całym przebiegu nie prowadzącym do równości wartość (liczba prawych $A$) plus (liczba prawych $P$) nie maleje, również na $c$, $g$ i nowych regułach dodających. W końcowym źródle ma być zerowa. Nie mogło więc dojść do cichej ani prywatnej utraty górnego tokenu. Dopóki potrzebna jest jakakolwiek późniejsza zmiana sterowania, dodanie drugiego sterowania uniemożliwia sukces: przy dwóch różnych typach każdy ma strażnika przy zmianie, a dwie kopie jednego typu po pierwszej zmianie dają oba typy. Jak w K16 do pierwszego wejścia do świeżego $Q_F$ sterowanie jest pojedyncze. Nie może zniknąć ani zostać zmienione z $I$ przez starą bazę. Pierwszą zmianą musi być więc bazowe $g$ przy braku $D$. Wszystkie początkowe kopie $D$ zużyto przez $c$. Przed bramką jedyna stara baza potencjalnie zużywająca $X$ jest strzeżona przez $I$. Wszystkie reguły dodające liczniki oprócz $c$ dodają też sterowanie. W chwili przejścia przez bramkę zapotrzebowanie na licznikach wynosi dokładnie $nX$.

Możliwe dodatkowe znaczniki faz przed bramką nie osłabiają ograniczeń. Znacznik może zablokować opcjonalne zmniejszenie, a skasowanie go usuwa wyłącznie sam znacznik. Projekcja przebiegu po bramce na sterowanie i liczniki, jak w części 4 dowodu K16, nadal daje świadczący przebieg odwróconego programu z zapotrzebowania $nX$. Nowe $c$ jest po bramce niedostępne, a każde nowe strażnicze $g$ dodaje sterowanie. Po pierwszym wejściu do $Q_F$ nie można w ten sposób skasować dodatniego zapasu. To kończy drugi kierunek. Warianty S i L mają tę samą słabą bisymilarność.

**PROVED — niezależne parametry.** Dla dwóch danych zbiorów konfiguracji $U=A+I+\mathbb ND$, $V=I+\mathbb ND$ problem, czy istnieje $u\in U,v\in V$ z $u\,R_\omega^{\rm L}\,v$, jest $\Sigma^0_1$-zupełny na tych gramatykach. Różne parametry rozdziela ślad $c^k$, a na tych gramatykach zachodzi $R_\omega^{\rm L}={\approx}$ przez skończone rozgałęzienie słabe. Równe parametry dają więc dokładnie pytanie K16. Górna granica wynika z enumeracji parametrów i rozstrzygalności podanego punktu. [Dolna granica i kompletność dla osi K16](../examples/gramatyka-diagonalna-006.md)

**PROVED — zakres dla jednego ruchu.** Dodajmy dwa generatory $J_L,J_R$ o cichych pętlach $J_i\to J_i+D$ i nowych widocznych wyjściach $J_L\xrightarrow a A+I$, $J_R\xrightarrow a I$. Generatory nie pojawiają się w regułach poprzedniej gramatyki. Zbiory celów ścieżek $\tau^*a$ z tych generatorów to dokładnie $U,V$. Poprzedni wynik dotyczy więc dwóch tak opisanych zbiorów. Gdy zezwolimy po $a$ na dalsze ruchy ciche, obie strony mają wśród słabych celów stan pusty: wystarczy wyjść bez produkcji kopii $D$ i cicho usunąć $I$ oraz dolne tokeny. W szczególności test przecięcia tych dwóch pełnych zbiorów słabych odpowiedzi jest zawsze dodatni dla tej konkretnej bramki.

## Dwa pełne słabe ruchy z ustalonych źródeł

**PROVED.** Dla danej zwykłej BPP, skończonych konfiguracji $J_L,J_R$ i widocznej litery $a$ pytanie

$$
\exists u,v\quad J_L\Rightarrow_a u\ \land\ J_R\Rightarrow_a v\ \land\ u\approx v
$$

jest $\Sigma^0_1$-zupełne. Dotyczy to również wersji z $u\,R_{\omega}^{\rm L}\,v$ zamiast $u\approx v$. Trudność zachodzi już dla jednotokenowych źródeł, dwóch generatorów o cichych pętlach dodających po jednej kopii tego samego typu i bez możliwości powrotu do generatorów po literze $a$. Każdy cel obu słabych ruchów nie ma żadnego silnego ruchu cichego.

**Konstrukcja.** Używamy poprzedniej gramatyki z zamrożonym progiem. Dodajemy świeże typy $L,R,Z,M$. Zastępujemy jedyną produkcję o etykiecie $c$ przez $D\xrightarrow c X+Z$. Dla świeżej litery $b$ dodajemy dokładnie pięć reguł

$$
L\xrightarrow b M+I+A,\quad R\xrightarrow b M+I,\quad
Z\xrightarrow b M+I+A,\quad
M\xrightarrow b M+I,\quad M\xrightarrow b M+I+A.
$$

Żaden z nowych typów nie ma innych reguł. Generatory mają jedyne reguły $J_i\xrightarrow\tau J_i+D$, $J_L\xrightarrow a L$, $J_R\xrightarrow a R$. Oznaczmy nową równoważność przez $\approx'$, a równoważność gramatyki sprzed dodania tych sześciu typów przez $\approx_0$.

**Lemat o $M$.** Na konfiguracjach bez generatorów z co najmniej jedną kopią $M$ wymazujemy $M,L,R,Z$ i oznaczamy projekcję przez $\pi$. Wtedy $s\approx' t$ zachodzi dokładnie, gdy $\pi(s)\approx_0\pi(t)$, o ile obie strony zawierają $M$.

**Dowód.** Rozważmy stary system wzbogacony o przejścia z każdego stanu $x$ do $x+I$ oraz $x+I+A$ z etykietą $b$. Na stanach z $M$ projekcja jest silną bisymulacją z tym systemem w sensie grafu funkcji. Każdy nowy ruch $b$ daje jedno z tych dwóch wyjść i oba można podnieść przez wybraną kopię $M$. Każda stara reguła działa na starym typie. Jedna wytwarza dodatkowo $Z$, który znika pod projekcją. Wszystkie ruchy zachowują obecność $M$. Stara słaba bisymilarność pozostaje bisymulacją w systemie z dodatkowymi przejściami, gdyż po $b$ można do obu stron dodać ten sam kontekst, zachowując $\approx_0$. Odwrotnie, po pominięciu świeżej widocznej litery $b$ każda bisymulacja nowego systemu wciąż pasuje do wszystkich starych ruchów, których słaba odpowiedź nie używa $b$. To dowodzi obu kierunków.

**Lemat o przedwczesnym odczycie.** Mamy $L+Z\approx' R+Z$. Z obu stron możliwe są w tej parze wyłącznie kroki $b$. Na lewy atak z $L$ bądź z $Z$ prawa strona odpowiada ze swojego $Z$. Na prawy atak z $Z$ lewa odpowiada z $Z$. W tych przypadkach oba cele zawierają $M$ i mają tę samą projekcję $I+A$. Na prawy atak z $R$ lewa strona odpowiada z $L$ i cicho usuwa wytworzony $A$. Obie projekcje to $I$. Poprzedni lemat uzasadnia dopasowanie. Przez kongruencję wolno dołożyć dowolny wspólny kontekst.

**Właściwość wejść.** Dla każdego $n$ zachodzi

$$
L+nD\approx' R+nD\quad\Longleftrightarrow\quad A+I+nD\approx_0 I+nD.
$$

Jeśli prawa równość zachodzi, sprawdzamy silne ataki z par $(L+nD+w,R+nD+w)$ dla dowolnego wspólnego starego kontekstu $w$ bez $D$ i generatorów, dodając te pary i ich odwrotności do $\approx'$. Pozostałe warunki bisymulacji są następujące.

* Po ruchu $b$ z $L$ lub $R$ odpowiadamy drugą bramką. Cele zawierają $M$, a pod projekcją są równoważne przez założenie i wspólny kontekst $w$.
* Ruch $c$ zużywa jeden $D$ i stwarza $Z$ po obu stronach. Po jego skopiowaniu cele są w $\approx'$ z lematu o przedwczesnym odczycie.
* Każdy pozostały ruch $w$ lub strażnika $D$ kopiujemy. Żadna stara reguła nie tworzy $D$, a reguły $g,h$ z $D$ go zachowują. Zmieniony wspólny kontekst jest zatem ponownie dopuszczalny.

W przeciwnym kierunku rozważmy lewy silny $b$ do $M+A+I+nD$. Z $R+nD$ nie ma żadnego niepustego cichego prefiksu, a $b$ może wykonać wyłącznie $R$. Sufiks pozostawia $I$ albo zamienia ten token w $A$ lub go traci. W dwóch ostatnich przypadkach na prawym celu brak słabego prywatnego odczytu $b_I$, który ma lewy cel. W pierwszym przypadku jedynym celem jest $M+I+nD$. Lemat o $M$ daje dokładnie wymaganą prawą równość.

**Redukcja i jej zakres.** Z $J_L$ pełne cele słabego $a$ to dokładnie $L+nD$, a z $J_R$ dokładnie $R+mD$: po wyjściu żaden obecny typ nie ma cichej reguły. Również w nowym systemie maksymalna długość śladu $c^*$ z takich celów wynosi dokładnie odpowiednio $n,m$. Wyklucza to $n\ne m$ na skończonym poziomie L. Dla $n=m$ właśnie udowodniona równoważność przywraca pytanie K16. Z każdego celu i ze wszystkich jego dalszych pochodnych mamy skończone zbiory słabych przejść danej etykiety, ponieważ żaden generator nie może już się pojawić, a ciche reguły pozostają ściśle malejące. Stąd $R_\omega^{\rm L}={\approx'}$ na zamkniętym podsystemie bez generatorów. Górna granica dla dowolnych BPP wynika w wersji bisymilarności z enumeracji par celów i półalgorytmu K1, a w wersji $R_\omega^{\rm L}$ z enumeracji par celów i decyzji K20. [Półalgorytm dla słabej bisymilarności](../literature/podstawy.md) · [Decyzja dla jednej pary na poziomie $\omega$](decyzja-pierwszego-poziomu-granicznego.md)

**PROVED — wystarczą dwa zbiory cichych pochodnych.** Problem jest również $\Sigma^0_1$-zupełny dla $\exists u,v\ (p\Rightarrow_\tau u\ \land\ q\Rightarrow_\tau v\ \land\ u\approx v)$ i analogicznie dla $R_\omega^{\rm L}$. W generatorach zamieniamy widoczne wyjścia $a$ na ciche i dodajemy prywatną widoczną pętlę $s_i$ na każdym $J_i$, o etykietach różnych od siebie i od całej dotychczasowej gramatyki. Dla pary startów $J_L,J_R$ żadna prawa pochodna nie ma słabej akcji $s_L$ i żadna lewa nie ma $s_R$. Para pochodnych, w której pozostał choć jeden generator, nie przeżywa zatem nawet pierwszej rundy L. Pochodne po usunięciu obu generatorów są dokładnie badanymi rodzinami. Półalgorytmy górnej granicy stosują się również do cichych ścieżek pustych lub niepustych.

**OPEN.** Pytanie o wspólną klasę celów ma dwa kwantyfikatory egzystencjalne. Warunek jednej rundy bisymulacji ma postać „dla każdego ataku istnieje odpowiedź”. Konstrukcja nie daje dotąd nierozstrzygalności $R_{\omega+1}^{\rm L}$ ani zwykłej słabej bisymilarności dla jednej podanej pary.

## Jedna ustalona konfiguracja i jedna półprosta

**PROOF SKETCH — do osobnego sprawdzenia.** Z tych samych maszyn otrzymujemy wariant pytania $\exists n\ (G\approx C+nU)$ z **jedną ustaloną lewą konfiguracją**. Przyjmijmy $Z=L$, ponieważ oba typy miały identyczne reguły. Pomijamy oba generatory $J_i$. Dodajemy świeże $G,C,U$, świeże $a$ i dokładnie następujące reguły:

$$
U\xrightarrow\tau D,\qquad U\xrightarrow\tau L,\qquad U\xrightarrow b U+M+I+A,\qquad
G\xrightarrow\tau G+U,\qquad G\xrightarrow a L,\qquad C\xrightarrow\tau G,\qquad C\xrightarrow a R.
$$

Stare konfiguracje nie uzyskują nowych ruchów. Sprawdzenia potrzebne do gry na półprostej są następujące.

1. $L+L\approx R+L\approx L$. Jedyną decyzją jest $b$. Bogate wyjście daje $M+I+A$ po projekcji, a uboższe $M+I$ można dopasować, usuwając $A$ w cichym sufiksie.
2. $G+L\approx G$. Z prawej można cicho doprodukować $L$, więc lewy atak można skopiować z identycznym celem. Prawy krok produkcji kopiuje lewa strona, pozostawiając ten sam kontekst $U$, a prawy $a$ daje $L$ przy lewym $2L\approx L$. Formalnie bierzemy wszystkie wspólne konteksty pary: ruch z kontekstu kopiujemy, a każde podane dopasowanie zachowuje go. Ponadto $G+U\approx G$, gdyż $G\Rightarrow_\tau G+U\Rightarrow_\tau G+L\approx G$. Ogólnie jeśli $x\Rightarrow_\tau y\Rightarrow_\tau x'$ i $x'\approx x$, to $x\approx y$: ruch z $y$ można skopiować po przejściu $x\Rightarrow_\tau y$, ruch z $x$ dopasować po przejściu $y\Rightarrow_\tau x'$.
3. $C+M\approx G+M$. Ruch z prawej odtwarzamy po zmianie $C\to G$. Na lewy $a$ odpowiedzią jest $a$ z $G$, z celami $M+R\approx M+L$. Na $b$ z $M$ druga strona robi ten sam krok, a nowo dodane stare tokeny stanowią wspólny kontekst. Podobnie $C+L\approx G$: na ruch z $G$ przechodzimy przez $G+L\approx G$, na cichą zmianę $C$ odpowiada postój, na lewy $a$ otrzymujemy $R+L\approx L$, na lewy $b$ z $L$ doprodukowujemy $L$ z $G$ i kopiujemy $b$. Po ostatnim kroku stosujemy $C+M\approx G+M$.
4. Załóżmy $L+nD\approx R+nD$. Wówczas $L+mD+sU\approx R+mD+sU$ dla każdego $m+s=n$. Sprawdzamy te pary ze wspólnymi kontekstami. Konwersja $U\to D$ zachowuje sumę, konwersja $U\to L$ daje równoważność z punktu 1, a $c$ z $D$ wytwarza $L$ po obu stronach. Pozostałe strażnicze akcje $D$ wytwarzają tylko wspólny kontekst. Gdy $s>0$, na $b$ z bogatego $L$ odpowiada reguła $b$ z $U$, zachowująca ten token: powstaje ten sam kontekst i nadmiar $R$ absorbowany przez $M$. Na $b$ z uboższego $R$ odpowiada $L$ i kasuje $A$. Atak $b$ z $U$ kopiujemy i używamy $M+L\approx M+R$. Przypadek $s=0$ to założenie.
5. Przy tym samym założeniu $C+mD+sU\approx G+mD$ dla $m+s=n$. Prawy atak można odtworzyć po $C\to G$, ponieważ $G+sU\approx G$. Cichą zmianę samego $C$ dopasowuje postój. Na lewy $a$ gracz z $G$ doprodukowuje dokładnie $sU$ i wychodzi do $L$, co daje parę z punktu 4. Na $U\to D$ doprodukowuje i zamienia jedną kopię $U$ w $D$, a na $U\to L$ może stać dzięki $C+L\approx G$ i $G+U\approx G$. Zużycie $D$ przez $c$ dostarcza $L$ po obu stronach. Na $b$ z $U$ doprodukowuje pełne $sU$ i kopiuje ten atak, stosując $C+M\approx G+M$. Na strażnicze ruchy $D$ kopiujemy z tego samego $D$. Zestaw par można znowu domknąć na wspólny kontekst przez kopiowanie ruchu z kontekstu.
6. Jeżeli $L+nD\not\approx R+nD$, Spoiler może słabo zaatakować $a$ z $C+nU$ do $R+nD$. Każda odpowiedź z $G$ ma postać $L+jD+sU+tL$. Ma cichą pochodną $(1+t)L+(j+s)D\approx L+(j+s)D$. Z $R+nD$ nie ma niepustej cichej odpowiedzi. Jeśli $j+s\ne n$, rozróżnia liczba powtórzeń $c$. Przy $j+s=n$ rozróżnia założenie. Dla dowolnego ustalonego $n$ z ujemną odpowiedzią możliwe warianty różne od $n$ odróżnia wspólny horyzont najwyżej $n+1$ po konwersji. Wariant równy $n$ ma skończony horyzont rozróżnienia w zamkniętym podsystemie bez $G,C,U$. Uwzględniając pierwsze otwarcie i jedną cichą rundę konwersji, otrzymujemy też $G\not\mathrel{R_\omega^{\rm L}} C+nU$.

**OPEN — etap jednej pary.** Wstawienie $C+nU$ jako odpowiedzi z generatora na wyróżniony atak do $G$ wnosi dodatkowe cele z cichego sufiksu. W szczególności $C\xrightarrow\tau G$, więc prawa strona może dopasować atak do $G$ nawet na instancji, na której każdy $C+nU$ jest nierównoważny z $G$. Potrzebna jest bramka zachowująca ten nieruchomy cel i możliwość kontroli wyboru $n$ przez Duplikatora po uwzględnieniu wszystkich cichych sufiksów.
