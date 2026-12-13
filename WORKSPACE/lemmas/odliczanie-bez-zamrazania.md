# Od progu maszyny z resetami do jednej pary zwykłej BPP

**PROVED.** Z programu deterministycznego $P$ można obliczyć skończoną gramatykę BPP oraz dwa jej typy $S,J$ takie, że

$$
P\text{ zatrzymuje się}\quad\Longleftrightarrow\quad S\approx J
\quad\Longleftrightarrow\quad S\,R_{\omega+1}^{\rm L}\,J.
$$

Para zawsze należy do $R_\omega^{\rm L}$. Przy programie działającym bez końca w obu wariantach gry ostatnim przeżytym poziomem jest dokładnie $\omega$. W konstrukcji wystarczy jedna cicha reguła powodująca nieograniczony wzrost. Wszystkie używane reguły przepisują pojedynczy token. Opisane dalej „sprawdzenie liczności” polega na serii zwykłych ruchów w grze.

## Jedyna przesłanka z konstrukcji maszynowej

**PROVED (K16).** Istnieje efektywny przepis na gramatykę $G_0$, dolny typ $A$, typ sterowania $Q$ i osobny licznik $X$, dla których

$$
P\text{ zatrzymuje się}\quad\Longleftrightarrow\quad
\exists n\ge0\quad A+Q+nX\ \approx_0\ Q+nX .
$$

Kompilator do maszyny z resetami pozwala w stanie obserwacji pokrywać dowolne $n$ dokładnie przy nieskończonym przebiegu $P$. Po zatrzymaniu po $H$ instrukcjach maksymalna osiągalna wartość na obserwacji to $H+1$. Drugi kompilator przypisuje pokrywalności $n$ **nierównoważność** powyższej pary. Z jego reguł wykorzystamy jeszcze trzy fakty. Typ $A$ ma cichą regułę do zera. Każdy typ górny, w tym $Q$ oraz $X$, ma jedyną cichą regułę do $A$. Prywatną widoczną literę $b_X$ wykonuje wyłącznie $X$ przez $X\xrightarrow{b_X}A$. W szczególności cicho nigdy nie powstaje $X$. [Budowa maszyny z programu](../examples/gramatyka-diagonalna-006.md) · [Tablica K16 i obie strategie](../proof_attempts/maszyny-resetujace-006.md)

## Siedem nowych typów

Wprowadźmy nowe typy $S,J,F,R,D,B,M$ oraz trzy nowe, różne widoczne etykiety $a,b,c$, nieobecne w $G_0$. W tabeli $p=A+Q$, $q=Q$. Wielkie $B$ jest typem, a $b$ jest etykietą. Każda komórka z dwiema prawymi stronami oznacza dwie produkcje.

| Źródło | Etykieta | Cel |
|---|---|---|
| $S$ | $\tau$ | $J$ |
| $S$ | $a$ | $F$ |
| $J$ | $\tau$ | $J+D$ |
| $J$ | $a$ | $R$ |
| $F$ | $c$ | $F+X$ |
| $R$ | $c$ | $F+X$ |
| $D$ | $c$ | $X$ |
| $F$ | $b$ | $M+p$ lub $M+q$ |
| $R$ | $b$ | $M+q$ |
| $D$ | $b$ | $M+p$ |
| $B$ | $b$ | $M+p$ |
| $M$ | $c$ | $M+X$ |
| $M$ | $b$ | $M+p$ lub $M+q$ |

W **każdej** starej produkcji o źródle $X$ dopisujemy po prawej jeden $B$, także przy starej regule cichej oraz przy $b_X$. Wszystkie pozostałe stare reguły zachowujemy. Nie dopisujemy $B$ do reguł tabeli o prawych stronach zawierających $X$. Nową bisymilarność oznaczamy $\approx$.

**PROVED — projekcja po pojawieniu się $M$.** Na stanach bez $S,J$ i z co najmniej jedną kopią $M$ projekcja $\pi$ wymazuje $F,R,D,B,M$. Dla dwóch takich stanów $u,v$ zachodzi

$$u\approx v\quad\Longleftrightarrow\quad\pi(u)\approx_0\pi(v).$$

Do starego systemu przejść dodajmy z każdego stanu $x$ widoczne ruchy $c$ do $x+X$ i $b$ do obu stanów $x+p,x+q$. Projekcja jest silną bisymulacją w sensie grafu funkcji na ten system. Każda nowa reguła w tym obszarze ma jeden z trzech wskazanych obrazów, wszystkie trzy są zawsze dostępne dzięki $M$, a dopisany w starych przepisaniach $B$ jest wymazywany. Stara bisymilarność jest kongruencją dla dodawania wspólnego kontekstu, więc dopasowuje również wszystkie trzy dodatkowe ruchy. Z kolei aby dopasować stary ruch, słaba odpowiedź nie może użyć żadnej z nowych widocznych liter. Ograniczając obowiązki każdej bisymulacji rozszerzonego systemu do starych etykiet, otrzymujemy więc bisymulację starego. To ustala równoważność w obie strony. Stany osiągalne z tego obszaru pozostają w nim.

**PROVED — dwie rodziny pomocnicze.** Dla $t\ge0$ zachodzą

$$F+tD\approx F,\qquad F+B\approx R+tD+B.$$

W obu dowodach wystarczą silne ataki i słabe odpowiedzi. Do relacji dołączamy pary odwrotne oraz wszystkie wspólne konteksty par. Krok ze wspólnego składnika można zawsze skopiować, zachowując obie wyróżnione strony. Dla pierwszej rodziny po $c$ z $D$ albo $F$ obie strony mają po jednym $F$ i wspólne $X$, a liczba pozostałych $D$ przy kontrolerze jest dowolna. Po $b$ zawsze można uzgodnić projekcję po $M$, także gdy akcję wykonał $D$. Dla drugiej rodziny po prawym $c$ z $D$ zostaje ten sam schemat z $t-1$ oraz wspólnym $X$. Prawe $c$ z $R$ i lewe $c$ z $F$ można dopasować wzajemnie. Dostajemy pierwszą rodzinę ze wspólnym $B+X$. Na lewe $b$ do projekcji $p$ można odpowiedzieć prawym $B$, a do projekcji $q$ prawym $R$. W drugą stronę oba obrazy oferuje $F$. Projekcja uzasadnia każde z tych dopasowań. Zamyka to wszystkie obowiązki.

## Przeniesienie dokładnie jednego parametru

**PROVED.** Dla każdego $n\ge0$

$$F\approx R+nD \quad\Longleftrightarrow\quad p+nX\approx_0 q+nX.$$

Załóżmy najpierw równoważność po prawej. Do relacji dodajmy dla $0\le k\le n$ pary

$$\big(F+kX,\ R+(n-k)D+kX\big),$$

ich odwrotności i wspólne konteksty. Oto sprawdzenie dla pojedynczych silnych ruchów.

* Po prawym $c$ z $D$ lewa odpowiedź z $F$ przechodzi do następnego $k$. Na prawe $c$ z $R$ odpowiadamy z $F$, a na lewe $c$ z $F$ wybieramy prawe $R$. Pierwsza rodzina pomocnicza daje równoważność celów.
* Na lewe $b$ do projekcji $q+kX$ odpowiada prawy $R$. Do projekcji $p+kX$ odpowiada prawy $D$, jeśli $k<n$. Przy $k=n$ odpowiada $R$, a projekcje są równoważne z założenia. Każde prawe $b$ można skopiować co do jego projekcji, wybierając odpowiednią regułę $F$.
* Dowolny stary ruch z jednej z liczonych kopii $X$, także cichy, kopiujemy na drugiej stronie. Oba ruchy wytwarzają $B$, więc druga rodzina pomocnicza zamyka tę gałąź wraz z pozostałymi wspólnymi tokenami. Ruch z dodanego wspólnego kontekstu zwyczajnie kopiujemy.

Załóżmy teraz $p+nX\not\approx_0 q+nX$. Spoiler gra z prawej $n$ razy silne $D\xrightarrow c X$. Z $F+kX$ jedynym źródłem widocznego $c$ jest $F$. Cichy prefiks lub sufiks odpowiedzi może poświęcić $X$ przez przejście do $A+B$, lecz nie może wytworzyć $X$. Jeśli do tego doszło, Spoiler ma po prawej więcej $X$ i powtarza prywatną literę $b_X$. W całej nowej gramatyce tylko $X$ ją wykonuje, a ciche kroki nigdy nie zwiększają liczby $X$. W szczególności uzyskany $B$ nie pomoże dopasować ani jednego $b_X$. Przy braku takiej straty po wszystkich $n$ rundach para wynosi dokładnie $(F+nX,R+nX)$.

Następnie Spoiler gra lewe silne $b$ do $M+p+nX$. Każda odpowiedź z utratą $X$ ma mniej niż $n$ kopii tego typu, bo ani $p$, ani $q$ nie zawiera $X$ i żadne nowe $b$ go nie produkuje. Wygrywa wówczas seria **lewych** $b_X$. Obejmuje to próbę wytworzenia $B$ przed $b$, a następnie użycia jego bogatszego wyjścia. Bez straty $X$ przed $b$ prawy stan zawiera tylko $R$ i $nX$, więc odpowiada przez $R\xrightarrow b M+q$. Ewentualny cichy sufiks ma projekcję $u$ osiągalną cicho z $q+nX$. Gdyby $u\approx_0 p+nX$, mielibyśmy

$$p+nX\ \Rightarrow_\tau^{G_0}\ q+nX\ \Rightarrow_\tau^{G_0}\ u\ \approx_0\ p+nX.$$

Stan pośredni na takiej ścieżce jest bisymilarny z początkowym. Ruch ze środka kopiuje się z początku, a ruch z początku można dopasować przez końcowy stan $u$ po cichym prefiksie ze środka. Pierwszą ścieżkę daje skasowanie $A$. Otrzymalibyśmy $p+nX\approx_0 q+nX$ wbrew założeniu. Z lematu o projekcji wszystkie rzeczywiste odpowiedzi przegrywają. Argument obejmuje $n=0$, kiedy Spoiler zaczyna od $b$.

## Pierwszy poziom graniczny i jedna dalsza runda

**PROVED.** Bez względu na $P$ zachodzi $F\,R^{\rm L}_h\,(R+sD)$ dla każdego $h<\omega$ i $s\ge h$. Dowodzimy tego przez indukcję. Poziom zerowy jest uniwersalny. Źródła nie mają kroków cichych, więc przed widoczną akcją nie ma żadnego niepustego prefiksu. Przy $s\ge h>0$ każdy silny $b$ można od razu dopasować do pary w pełnej bisymilarności, zgodnie z analizą powyżej przy obecnym $D$. Każdy cichy sufiks dopasowuje się następnie wewnątrz bisymulacji. Podobnie zachowują się parowane ruchy $c$ z $F,R$ oraz ich sufiksy. Po prawym $c$ z $D$ bez sufiksu odpowiedzią jest $F\xrightarrow c F+X$. Używamy hipotezy dla $s-1\ge h-1$ oraz kongruencji $R^{\rm L}_{h-1}$ względem dodania $X$. Jeśli w ataku nastąpił niepusty cichy sufiks, jedyny aktywny cicho token $X$ musiał przejść do $A+B$. Kopiujemy sufiks i otrzymujemy drugą rodzinę pomocniczą w pełnej bisymilarności. Słaby postój obsługuje indukcja dla $s\ge h-1$.

**PROVED.** Jedynym silnym atakiem z $(S,J)$ wymagającym innych celów niż identyczne jest lewy $S\xrightarrow a F$. Pełne odpowiedzi prowadzą dokładnie do $R+nD$, $n\ge0$, gdyż $D$ i $R$ są cicho nieruchome. Każdy prawy ruch można skopiować po $S\xrightarrow\tau J$, a lewy $S\xrightarrow\tau J$ pasuje do postoju. Jeśli znaleziono równoważną odpowiedź na $a$, te reguły dają pełną bisymulację. Odwrotnie, brak takiej odpowiedzi wyklucza bisymilarność.

W grze L każdy słaby atak z $S$ po początkowym przejściu do $J$ można skopiować z $J$. Bez tego przejścia pozostaje bezpośredni $a$ do $F$ lub postój. Dla każdego skończonego horyzontu odpowiedź na $a$ dobiera $n$ na mocy poprzedniego lematu, a dla postoju stosujemy indukcję po horyzoncie. Stąd $S\,R_\omega^{\rm L}\,J$. Po wyjściu z obu nowych typów $S,J$ ciche domknięcie każdej skończonej konfiguracji jest skończone. Stare ciche kroki niszczą jeden górny token albo jedno $A$, a każdy dopisany $B$ jest cicho nieruchomy. Zatem wszystkie zbiory słabych odpowiedzi na ustalony atak są tam skończone. W obu wariantach $R_\omega$ na tym podsystemie jest zwykłą bisymilarnością, bo malejące niepuste zbiory dobrych odpowiedzi w zbiorze skończonym mają niepuste przecięcie.

Jeśli żadne $n$ nie działa, bezpośredni silny atak $S\xrightarrow aF$ odrzuca zatem korzeń na poziomie $\omega+1$ w obu grach. W S przeżycie wszystkich skończonych poziomów wynika z ich przeżycia w L przez ograniczenie wyboru ataków. Jeśli jakieś $n$ działa, korzeń jest bisymilarny. To kończy dowód. Dolna granica korzysta jedynie z K16, niezależnie od algorytmu K20. Górna granica $\Sigma^0_1$ dla pełnej bisymilarności wynika z półprocedury Esparzy, a dla $R_{\omega+1}^{\rm L}$ z certyfikatu wykorzystującego K20. [Półprocedura dla bisymilarności](../literature/podstawy.md) · [Półprocedura dla dalszej rundy L](wlokno-i-stabilizacja.md)

**Zakres.** W dowodzie istotne jest sprawdzanie utraconego $X$ po dowolnym cichym fragmencie odpowiedzi. Sama zamiana $T$ na cicho kasowalny licznik bez prywatnego odczytu nie daje tego argumentu. [Wariant z cicho nieruchomym tokenem progowym](../proof_attempts/dwa-wybory-i-odliczanie.md)
