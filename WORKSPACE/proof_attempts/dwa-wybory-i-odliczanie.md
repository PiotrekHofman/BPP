# Od dwóch niezależnych wyborów do jednej pary przez widoczne odliczanie

**Cel i status.** Redukcja problemu stopu do zwykłej słabej bisymilarności skończonych konfiguracji w skończonych gramatykach BPP. Poniższe dwa etapy stanowią jeden dowód matematyczny. Używamy gry z silnym atakiem i słabą odpowiedzią do wykazania słabej bisymilarności. Do wykazania skończonego poziomu porażki używamy aproksymanty z dwoma słabymi ruchami $R_h^{\rm L}$. Każdy obrót gry pozwala atakować z dowolnej strony. **PROVED.** Sprawdzono osobno oba kierunki obu bramek i przesłankę maszynową. [Audyt](../logs/audyt-redukcji-jednej-pary.md) · [Krótszy wariant bezpośrednio na K16](../lemmas/odliczanie-bez-zamrazania.md)

## Wymagania wobec wejściowej gramatyki

**Założenia.** W starej gramatyce $G_0$ wyróżniono typy $P,Q,T$. $P,Q,T$ nie mają żadnych reguł cichych. Jedna produkcja $T\xrightarrow d w_d$ zużywa $T$ bez odtworzenia jego kopii. Litera $d$ jest widoczna. Każda inna produkcja zachowuje liczbę $T$, a produkcje zaczynające się z innych typów nie wprowadzają $T$. Zachodzą te własności w [gramatyce zamrożonego progu](../lemmas/zamrozony-prog-maszyny-resetujacej.md), po usunięciu jej dwóch zewnętrznych generatorów. Tam $P=L$, $Q=R$, $T=D$, $d=c$ i $w_d=X+Z$ w notacji tamtego pliku. Zachowujemy wszystkie stare reguły dla $P,Q,T$, łącznie z widocznymi strażnikami typu $T$. W szczególności nie zakładamy, że $d$ jest jedyną akcją dostępną z $T$.

**PROVED — wynik wejściowy z K16.** Z maszyny można efektywnie wyznaczyć takie $G_0,P,Q,T$, że zatrzymanie jest równoważne $\exists n\ (P+nT\approx_0 Q+nT)$. W tej rodzinie każdy stan starego systemu ma skończenie wiele celów dla każdej etykiety słabej, zatem na nim $\approx_0=R_\omega^{\rm L,0}$. Trzy zależności to kompilacja stopu do ograniczoności wyróżnionego licznika w stanie wyjściowym, kompilacja progu w K16 oraz zamrożenie wejścia z osłoniętym pierwszym odczytem. Ostatnie zamrożenie daje bisymilarność dla zgodnych indeksów dokładnie przy niepokrywalnym progu. [Kompilacja maszyny](../examples/gramatyka-diagonalna-006.md) · [K16](maszyny-resetujace-006.md) · [Zamrożenie, obie implikacje](../lemmas/zamrozony-prog-maszyny-resetujacej.md)

## Nowe reguły

Dodajemy do $G_0$ siedem typów $F,R,D,B,M,S,J$ i trzy widoczne litery $a,b,c$. Wszystkie nazwy są **świeże**, również względem liter strażniczych i prywatnych starej gramatyki. Zastępujemy jeden stary wiersz $T\xrightarrow d w_d$ przez $T\xrightarrow d w_d+B$. Dodajemy następujące produkcje i tylko te.

| Źródło | Produkcje |
|---|---|
| $F$ | $F\xrightarrow c F+T,\quad F\xrightarrow b M+P,\quad F\xrightarrow b M+Q$ |
| $R$ | $R\xrightarrow c F+T,\quad R\xrightarrow b M+Q$ |
| $D$ | $D\xrightarrow c T,\quad D\xrightarrow b M+P$ |
| $B$ | $B\xrightarrow b M+P$ |
| $M$ | $M\xrightarrow c M+T,\quad M\xrightarrow b M+P,\quad M\xrightarrow b M+Q$ |
| $S$ | $S\xrightarrow\tau J,\quad S\xrightarrow a F$ |
| $J$ | $J\xrightarrow\tau J+D,\quad J\xrightarrow a R$ |

Piszemy $\approx'$ dla słabej bisymilarności tej gramatyki. Po otwarciu nie mogą się już pojawić $S,J$. Wszystkie pozostałe nowe typy nie mają silnego ruchu cichego.

### Co widać po pierwszym $b$

**Lemat 1.** Na konfiguracjach bez $S,J$, zawierających przynajmniej jedno $M$, niech $\pi$ wymazuje $F,R,D,B,M$ i zachowuje wszystkie stare typy. Dla każdych dwóch takich stanów

$$x\approx' y\quad\Longleftrightarrow\quad\pi(x)\approx_0\pi(y).$$

**Dowód.** Rozważmy stary system przejść wzbogacony o trzy globalne widoczne kroki $u\xrightarrow c u+T$, $u\xrightarrow b u+P$, $u\xrightarrow b u+Q$ dla każdego $u$. Graf $\pi$ jest silną bisymulacją z tym systemem na wskazanym obszarze. Każdy nowy ruch $b$ albo $c$, z któregokolwiek zachowanego lub usuwanego typu, ma dokładnie jeden z tych trzech obrazów. Każdy z trzech ruchów można wykonać za pomocą jednej kopii $M$, która pozostaje po ruchu. Każdą starą produkcję można podnieść przez ten sam stary token, a przy produkcji $d$ dodatkowy $B$ znika po projekcji. Inne ruchy nie występują. Stare $\approx_0$ jest bisymulacją także po dodaniu tych trzech globalnych działań, ponieważ po nowym ruchu do obu stanów dodaje się ten sam kontekst. W odwrotną stronę bisymulacja nowego systemu po ograniczeniu alfabetu do starych liter wciąż jest bisymulacją. Odpowiedź na stary ruch składa się tylko z liter cichych i ewentualnie jednej starej widocznej. To daje równość relacji w obu systemach po projekcji.

### Odpowiedzi przed wybraniem $b$

**Lemat 2.** Dla wszystkich $t\ge0$ zachodzą $F+tD\approx' F$ oraz $F+B\approx' R+tD+B$.

**Dowód pierwszej równości.** Do $\approx'$ dodajmy wraz z odwrotnościami wszystkie pary $(F+tD+w,F+w)$ dla dowolnego wspólnego kontekstu $w$ bez $S,J$. Kopiujemy ruch $w$ dokładnie. Po $c$ każda strona dodaje $T$ do wspólnego kontekstu. Dodatkowo może zniknąć jeden $D$ po stronie z zapasem. Pozostajemy w relacji. Obie strony mogą po $b$ produkować $M+P$ oraz $M+Q$. Dodatkowy $b$ z $D$ produkuje $M+P$, pozostawia $F$, a obie strony mają po odpowiedzi tę samą projekcję i zawierają $M$. Stosujemy lemat 1. Innych ruchów tych typów nie ma.

**Dowód drugiej równości.** Rozpatrzmy $(F+B+w,R+tD+B+w)$ dla tego samego zakresu $t,w$. Po $c$ z prawego $D$ lewa strona wykonuje $c$ z $F$, zapas maleje o jeden i po obu stronach dochodzi $T$. Po $c$ z prawego $R$ obie strony mają $F+B+w+T$ z ewentualnym prawym zapasem $tD$, co jest równoważne z pierwszego twierdzenia i kongruencji. Na lewe $c$ można zawsze odpowiedzieć tym ostatnim sposobem. Po $b$ obie strony mogą wytworzyć $M+P$ lub $M+Q$. Po prawej wyjście do $M+P$ jest dostępne z $B$ nawet przy $t=0$, a do $M+Q$ z $R$. Lemat 1 stosuje się do wszystkich tych wyjść i pozostałości. Ruchy z $w$ kopiujemy dokładnie.

## Test po $n$ jednostkach odliczania

**Twierdzenie 3.** Dla każdego $n\ge0$ zachodzi

$$F\approx' R+nD \quad\Longleftrightarrow\quad P+nT\approx_0 Q+nT.$$

**Dowód od prawej.** Ustalmy $n$ spełniające prawy warunek. Do $\approx'$ dodajmy pary

$$(F+kT+w,\ R+(n-k)D+kT+w),\qquad 0\le k\le n,$$

oraz odwrotności. Wystarcza zakres starych kontekstów $w$ bez $T$. Sprawdzamy każdy silny ruch z obu stron.

1. Ruch z prawego $D$ o etykiecie $c$ musi zużyć jego kopię. Odpowiada za niego lewy $F$, zwiększając $k$ po obu stronach o jeden. Na prawe $c$ z $R$ odpowiada lewy $F$ i po obu stronach pozostaje $F$, z ewentualnym prawym zapasem $D$. Lemat 2 oraz kongruencja dają równoważność. Na każde lewe $c$ z $F$ wolno również odpowiedzieć z prawego $R$ tym ostatnim sposobem.
2. Na prawe $b$ z $R$ lewy $F$ odpowiada wariantem $M+Q$. Na prawe $b$ z $D$ odpowiada wariantem $M+P$. Na lewe $b$ do $M+Q$ odpowiada prawy $R$. W tych trzech przypadkach projekcje obu celów są identyczne. Na lewe $b$ do $M+P$ przy $k<n$ odpowiada prawy $D$, co pozostawia prawy $R$ w obecności $M$ i daje również tę samą projekcję. Przy $k=n$ odpowiada prawy $R$ do $M+Q$; wtedy projekcje są bisymilarne przez założenie o indeksie $n$ i wspólny kontekst $w$. Lemat 1 obejmuje wszystkie te odpowiedzi.
3. Ruch z $w$ kopiujemy po tej samej stronie kontekstu przeciwnika. Zgodnie z założeniem o źródłach w $G_0$ nie dotyka on $T$ ani nie wytwarza $B$. Ruch z $T$ zachowujący jego liczbę pozostawia $kT$ po obu stronach i dodaje tylko wspólną starą resztę, więc także kopiujemy. Jedyny destrukcyjny odczyt $d$ z $T$ tworzy po skopiowaniu wspólny $B$. Uzyskana para należy do $\approx'$ przez drugi wynik lematu 2 i kongruencję z całym wspólnym kontekstem pozostałym po akcji.

**Dowód od lewej.** W grze z $(F,R+nD)$ Spoiler wykonuje dokładnie $n$ silnych prawych ruchów $D\xrightarrow c T$, a następnie lewy $F\xrightarrow b M+P$. Przed ruchem $b$ wszystkie utworzone stany składają się wyłącznie z $F,R,D,T$. Żaden z nich nie ma kroku cichego, a $c$ jest świeża. Na każdy z pierwszych $n$ ataków jedynym możliwym lewym dopasowaniem jest $F\xrightarrow c F+T$. Na ostatni atak prawy $D$ jest już niedostępny, a pojedynczy $R$ musi przejść do $M+Q$. Cel $M+Q+nT$ nadal nie ma kroku cichego. Jedyną pozycją po odpowiedzi jest $(M+P+nT,M+Q+nT)$. Z lematu 1 jej bisymilarność jest równoważna $P+nT\approx_0 Q+nT$. To sprawdza również $n=0$, gdy pierwszym atakiem jest lewy $b$.

## Jedna para początkowa

**Twierdzenie 4.** Dla konstrukcji powyżej

$$S\approx' J\quad\Longleftrightarrow\quad \exists n\ P+nT\approx_0 Q+nT.$$

**Dowód.** Na silny atak $S\xrightarrow a F$ stan $J$ może odpowiedzieć dokładnie przez $J\Rightarrow_a R+nD$, $n\ge0$. Przed $a$ jedyne możliwe kroki ciche wytwarzają $D$, a po $a$ żaden z $R,D$ nie ma kroków cichych. Równość $S\approx' J$ daje więc $F\approx'R+nD$ dla któregoś $n$. Odwrotnie, dla takiego $n$ dopasowujemy ten silny atak podaną odpowiedzią. Na $S\xrightarrow\tau J$ wystarcza postój. Każdy silny atak z $J$ można skopiować z $S$ po $S\xrightarrow\tau J$. Dołączenie pary i jej odwrotności do $\approx'$ daje bisymulację. Stosujemy twierdzenie 3.

**PROVED — wniosek z kompilacji K16.** Jest to redukcja wiele-do-jednego stopu do słabej bisymilarności jednej pary zwykłej BPP, zarówno w konwencji S, jak L. Dodatnia półdecyzja K1 daje górną granicę $\Sigma^0_1$. Przy ujemnej instancji każde $(F,R+nD)$ odpada już na jakimś skończonym poziomie L. Rzeczywiście opisany ciąg ataków ma jednoznaczne odpowiedzi, a w podsystemie bez $S,J$ wszystkie słabe zbiory następców są skończone. Ściśle zmniejszające ciche reguły są tu nadal jedynymi niepustymi krokami cichymi. Zatem również $S\,R^{\rm L}_{\omega+1}\,J$ zachodzi dokładnie w instancjach dodatnich. Dowód wykorzystuje dla ujemnej strony jeden konkretny atak do $F$ i wszystkie rzeczywiste odpowiedzi, dla dodatniej pełną bisymulację.

**Kontrola ograniczeń.** Siedem nowych typów nie tworzy dwóch rodzajów kroków na jednym tokenie jednocześnie. Każdy podany wiersz przepisuje pojedynczy typ. Globalne dodawanie tokenów pojawia się wyłącznie w dowodzie projekcji, a w rzeczywistej gramatyce jego rolę pełnią trzy zwykłe kroki z $M$. Poświęcenie zapasu z prawej wymusza Spoiler kolejnymi atakami, zaś przedwczesne poświęcenie już wspólnie zbudowanego $T$ wytwarza wspólny $B$ zabezpieczający odpowiedź na $b$ przy obu stronach ruchu. Konstrukcja zależy od maszyny. Z samej nierozstrzygalności nie wynika brak pozycyjnej strategii Presburgerowskiej, bo wygrana zadanej takiej strategii może nie być efektywnie weryfikowalna.
