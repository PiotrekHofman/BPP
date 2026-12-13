# Kiedy koszt drogiego otwarcia już nie może zmaleć względem indeksu

**Cel.** Sprawdzić możliwość uzyskania dwóch wygrywających reguł o dużym przekroczeniu indeksu na różnych podciągach osi K15. W poniższej rodzinie dla każdej reguły można wyznaczyć dokładny budżet przez jedno zadanie na znakowaniach. Nie zakładamy ograniczenia liczby faz, strażników ani poziomów zagnieżdżenia. Punkty osi to $z_n=(A+nB,nB)$, $n\ge1$. Obowiązują [definicje budżetu i pozycji między rundami](../lemmas/budzet-powrotu.md).

## Rodzina gramatyk

**Definicja.** Typy to dolny $A$ i skończony zbiór górnych $H$, z wyróżnionym $B\in H$. Mamy $A\xrightarrow\tau0$ oraz $X\xrightarrow\tau A$, $X\xrightarrow{b_X} A$ dla $X\in H$, z osobnymi etykietami prywatnymi. Poza nimi są następujące wiersze z odrębnymi etykietami. Wiersz $(U,w,I)$ dodaje jedną regułę bazową $U\to w$ i po jednej regule $Y\to Y+w$ dla $Y\in I$, wszystkie z etykietą wiersza. Zakładamy $w\in\mathbb N^H$, $|w|\ge1$.

- Istnieje co najmniej jeden dolny wiersz z $U=A$ i $I=H\setminus\{B\}$. Mogą mieć różne wyniki $w$.
- Pozostałe wiersze mają dowolne $U\in H$ i dowolne $I\subseteq H$.

Są to zwykłe gramatyki H10. Reguła bazowa pozostaje legalna również przy obecnym strażniku. W [gramatyce K15](../examples/wymuszony-powrot-wykladniczy.md) występuje jeden dolny wiersz i sześć dalszych wierszy.

**Definicja pomocnicza.** Dla pojedynczego znakowania $x$ na $H\cup\{A\}$ zdefiniujmy następujące przepisania.

1. Dla dowolnego wiersza można przepisać $U\to w$ przy nieobecności wszystkich typów z $I$.
2. Dla każdego $Y\in I$ można przepisać $Y\to Y+w$ bez dalszych warunków.
3. Dla każdego $X\in H$ można przepisać $X\to A$.

Nie ma przepisu $A\to0$. Każdy krok ma jedno źródło i co najmniej jeden token potomny. Pomocnicza relacja używa testów zera wyłącznie w punkcie 1. Nie dodajemy ich do gramatyki BPP. Piszmy $F(x)=\min\{j:x\longrightarrow^*jB\}$, z wartością $\infty$ przy braku drogi. Dopuszczamy drogę pustą. Test $F(x)\le k$ jest skończony i efektywny, ponieważ całkowita liczba tokenów nigdy nie maleje i w każdym świadectwie do $jB$ z $j\le k$ wszystkie znakowania mają co najwyżej $k$ tokenów.

## Dokładny koszt zejścia do czystej pozycji

**PROVED.** Z każdej pary $(A+x,x)$ Duplikator może wymusić dokładny punkt $z_j$ z $j\ge F(x)$ przeciw każdej wygrywającej strategii Spoilera, licząc także pozycję początkową i dopuszczając $z_0=(A,0)$. Dla $F(x)=\infty$ ta sama obrona wygrywa. Dla $F(x)<\infty$ Spoiler wygrywa, unikając każdego $z_i+c$ dla $i>F(x)$ i dowolnego wspólnego kontekstu $c$. Oba wnioski obowiązują w S i L.

**Dolna granica w S.** Zatrzymajmy rozpatrywanie pozycji, gdy dolne liczności wynoszą $1,0$, a wspólna góra jest czystym $jB$. W pozostałych pozycjach $(A+x,x)$ Duplikator na prawy atak kasuje jedno lewe $A$ i kopiuje cały atak. Po lewym skasowaniu $A$ stoi. Otrzymuje w obu przypadkach równość stron. Gdy Spoiler wykonuje bazową górną regułę przy aktywnym $Y\in I$, Duplikator dodaje $w$ przez $Y$ i cicho zamienia zachowane $U$ w $A$. Przy bazowej dolnej regule i aktywnym $Y$ wystarczy dodanie $w$ z tego $Y$. Znowu następuje równość. Wszystkie pozostałe lewe ataki można skopiować. W wypadku dolnej bazy bez aktywnego $Y$ mniejsza strona ma potrzebne $A$, bo przy czystej górze i braku $A$ już zakończyliśmy rozpatrywanie. Skopiowany ruch pozostawia różnicę jednego $A$, a mniejsza konfiguracja wykonuje krok pomocniczy. W szczególności po prywatnej etykiecie realizuje punkt 3. Jeżeli obrona nie doszła do równości, to jej wszystkie pozycje przed pierwszą czystą odwzorowują drogę $x\longrightarrow^* jB$. Gdy taka pozycja nigdy nie nastąpi, Duplikator zawsze może odpowiedzieć, więc wygrywa.

**Dolna granica w L.** Ciche ruchy mogą tylko usunąć token górny, zastąpić go dolnym lub skasować dolny. Przy lewym słabym ataku z $A+x$ odnotujmy końcową górę $t$ i liczność dolną $d$. Z $x$ bierzemy krok o maksymalnej górze dla tej etykiety. Przy obecnym strażniku jest to $Y\to Y+w$, przy braku strażnika legalna baza, dla etykiety prywatnej $X\to A$, a dla cichej postój. Legalność dolnej bazy w czystej pozycji wynika jak w S. Maksymalny cel ma górę $m\ge t$ współrzędnie. W istocie w cichym prefiksie nie pojawia się żaden nowy górny typ, a baza górna usuwa źródło, którego wariant ze strażnikiem nie usuwa. Wybrany krok maksymalizuje także przyrost całkowitej liczby tokenów: dla strażnika jest to $|w|$, dla bazy $|w|-1$, dla odczytu i postoju zero. Możemy teraz zastąpić dokładnie $m-t$ górnych tokenów przez $A$. Niech $d_*$ będzie powstałą dolną licznością. Mamy $d\le d_*+1$ przez ograniczenie przyrostu sumy na większej stronie. Jeśli $d\le d_*$, po prawym cichym kasowaniu uzyskujemy równość stron. W pozostałym przypadku zostaje różnica jednego $A$, a wybrana odpowiedź jest drogą pomocniczą, obejmującą maksymalny krok lub postój i konwersje $m-t$. Prawy słaby atak Duplikator kopiuje po skasowaniu dodatkowego lewego $A$. Rozwijamy jedynie opis drogi mniejszej konfiguracji. Zakończenie obrony sprawdzamy na rzeczywistych końcach rund L, więc uzyskany $z_j$ jest faktycznie odwiedzony.

**Górna granica.** Ustalmy drogę z $x$ do $jB$, gdzie $j=F(x)<\infty$. Na większej stronie Spoiler utrzymuje dokładnie jedno dodatkowe $A$ względem planowanego znakowania. Realizuje kolejne kroki drogi jako silne ataki. Zaplanowaną konwersję $X\to A$ może wykonać przez prywatne $b_X$. Dla każdej słabej odpowiedzi o zgodnej górze prawa dolna liczność nie przekracza planowanej. Każdy zaplanowany krok daje bowiem maksymalną górę i maksymalny przyrost całkowity dla swojej etykiety przy danej górze. Przy braku dolnego źródła odpowiedź może stworzyć je cicho wyłącznie kosztem górnego tokenu, co uniemożliwia uzyskanie maksymalnej góry. Przy pierwszej rozbieżności gór Spoiler czyta powtarzając $b_X$ ze strony bogatszej na wybranym różnym typie. Odpowiedź zużywa co najmniej jedną jego kopię i różnica trwa do wygranej. Takie pozycje nie są $z_i+c$. W razie zgodnych odpowiedzi gra dochodzi do $(A+jB,jB)$. Spoiler gra lewą dolną bazę. Prawa strona musi poświęcić $B$ lub pozostawić atak bez odpowiedzi. Każda wcześniejsza pozycja ze zgodną górą ma co najwyżej $j$ kopii $B$ po lewej, ponieważ całkowita liczność na drodze pomocniczej nie maleje. To obejmuje także zakaz powrotów ze wspólnym kontekstem.

## Projekcja potomków i wszystkie otwarcia

**PROVED.** Dla dowolnych znakowań $x,y$ zachodzi $F(x+y)\ge F(x)+|y|$. W szczególności dla dowolnego $g$ i $m'\ge m$ dostajemy

$$F(g+m'B)\ \ge\ F(g+mB)+(m'-m),$$

w porządku z $\infty+k=\infty$. Istotnie, na dowolnej drodze od $x+y$ do $j'B$ oznaczmy początkowe tokeny $y$ i ich wszystkich potomków. Usuńmy oznaczone tokeny oraz kroki przepisujące oznaczone źródła. Każdy pozostawiony krok nadal ma źródło, a każdy wymagany brak typów nadal zachodzi. Na końcu każdy usunięty początkowy token ma przynajmniej jednego potomka, gdyż nie ma kroków kasujących. Zostaje czyste znakowanie z co najwyżej $j'-|y|$ kopiami $B$. Minimalizacja po $j'$ daje nierówność.

**PROVED.** Dla każdego ustalonego $K\ge0$ zbiór znakowań, z których Spoiler w grze na $(A+x,x)$ może wygrać bez osiągnięcia indeksu większego niż $|x|+K$, jest domknięty w dół współrzędnie. To dokładnie zbiór $\{x:F(x)-|x|\le K\}$. Jego dopełnienie ma skończenie wiele elementów minimalnych przez lemat Dicksona, więc zbiór ma opis PA. Ten sam argument działa dla $\{x:F(x)<\infty\}$. Nie otrzymujemy stąd jednej formuły PA z parametrem $K$. K15 pokazuje, że taka formuła nie zawsze istnieje, bo jej specjalizacja do $x=(n-1)B+A$ podałaby wykładniczy próg z parametrem.

**PROVED.** Na osi $z_n$ wszystkie otwarcia w S mają poniższe budżety $b_a(n)$ z konwencją zakazu indeksów od progu włącznie. Tabela obowiązuje także, gdy po ustalonym silnym otwarciu Spoiler może atakować słabo.

| Otwarcie legalne dla $n\ge1$ | Budżet |
|---|---|
| Każdy prawy ruch lub lewe $A\xrightarrow{\tau}0$ | $\infty$ |
| Lewa dolna baza $A\to w$ | $0$ |
| Lewe prywatne $b_B$ lub silne $B\xrightarrow{\tau}A$ | $1+F((n-1)B+A)$ |
| Lewa górna baza $B\to w$, $B\notin I$ | $1+F((n-1)B+w)$ |
| Lewa górna baza $B\to w$, $B\in I$ | $\infty$ |
| Lewy ruch $B\to B+w$ ze strażnika $B\in I$ | $1+F(nB+w)$ |

Przy ruchach o budżecie $\infty$ wypisanym jako stała Duplikator może od razu wyrównać obie strony. Bezpośrednio po lewej dolnej bazie równa góra jest niemożliwa, bo wymagane prawe $A$ powstaje kosztem $B$. W pozostałych wierszach skopiowanie otwarcia daje dokładnie mniejszy stan z argumentu $F$. Po każdej innej odpowiedzi górna rozbieżność pozwala na prywatny odczyt, a przy zgodnej górze prawa liczność $A$ jest najwyżej planowana, jak w górnym dowodzie. Wszystkie inne silne reguły mają w źródle nieobecny typ. Jeśli gramatyka nadaje identyczną silną krawędź dwóm formalnym opisom ataku, wartości w tabeli stosujemy do wykonalnej krawędzi. W obrębie jednego wiersza baza i reguła strażnika mają różne zmiany górnych liczności.

**Wniosek.** Dla każdej reguły z niezerowym skończonym budżetem podanym przez $1+F$ nadwyżka $b_a(n)-n$ jest niemalejąca, także po przyjęciu wartości $\infty$. Jeżeli reguła wygrywa na całej osi, to ta nadwyżka jest od pewnego miejsca stała albo dąży do nieskończoności. W szczególności nie można uzyskać reguły taniej na potęgach dwójki i o dowolnie wielkiej nadwyżce pomiędzy nimi. Dotyczy to również dwóch konkurencyjnych górnych reguł, nawet gdy pomijamy dostępną dolną bazę o budżecie zero. K15 realizuje możliwość trwałego wzrostu nadwyżki.

## Co musi się zmienić po dopuszczeniu reguł kasujących

**PROVED, gra S.** Dopuśćmy w górnych wierszach także $w=0$. Dla pomocniczej drogi $\pi$ od $x$ do czystego $jB$ niech $P(\pi)$ będzie największą licznością $B$ na tej drodze, łącznie z końcami. Wśród takich dróg minimalizujemy $P(\pi)$, otrzymując $P(x)$, z wartością $\infty$ przy braku drogi. Dokładne budżety w tabeli obowiązują teraz po zastąpieniu $F$ przez $P$. Istotnie, pod kanoniczną obroną w S gra przed pierwszym czystym celem dokładnie odpowiada drodze pomocniczej. Każda jej pozycja $(A+y,y)$ ma postać $z_i+c$ dla $i=y(B)$. Odwrotnie, każdy zaplanowany krok takiej drogi nadal daje maksymalną górę i maksymalną sumę na tej górze. Przy niezgodnej górze działa odczyt prywatny. To dowodzi obu granic dla największej liczby $B$ w rzeczywistej grze. W wariancie z kasowaniem samo minimum liczności końcowej nie ogranicza wcześniejszych liczności na wybranej drodze.

**PROVED, gra L.** Dla słabych kontynuacji stosujemy pomocnicze rundy. Jedna taka runda to jeden dozwolony krok maksymalny danej etykiety, opisany w dowodzie dolnej granicy dla L, po którym dowolną liczbę wybranych górnych tokenów zamieniamy w $A$. Dla cichej etykiety krok maksymalny jest postojem. Maksimum liczności $B$ liczymy tylko na granicach tych rund. Oznaczmy analogiczne minimum przez $P_{\rm L}(x)$. W tabeli dla silnego otwarcia i słabych kontynuacji podstawiamy $P_{\rm L}$ zamiast $F$. Dolny dowód z maksymalną górą działa także dla $w=0$, kiedy przyrost dla bazy wynosi $-1$. Każdy słaby ruch, którego Duplikator nie wyrównał, daje jedną taką rundę. Odwrotnie, Spoiler może wykonać jako jeden słaby atak wybrany krok maksymalny wraz z dowolnymi zamianami $X\to A$. Przy końcowej górze zgodnej z planem prawa dolna liczność nie przekracza planowanej, ponieważ wybrany krok osiąga największy możliwy przyrost, a dalsze zamiany zachowują sumę. Przy rozbieżności nadal działa prywatny odczyt. W czystym źródle bez dolnej liczności kończymy drogę, zamiast planować dalsze rundy.

Jeżeli $M$ jest największą liczbą nowych $B$ dodawanych na jednym kroku wiersza, to $P_{\rm L}(x)\le P(x)\le P_{\rm L}(x)+M$. Pierwsza nierówność dopuszcza zwykłe kroki jako pomocnicze rundy. Dla drugiej rozwijamy rundy: po ich kroku maksymalnym przybyło od źródła co najwyżej $M$ kopii $B$, a następnie liczba $B$ tylko maleje. To oszacowanie dotyczy przekroczenia indeksu, niezależnie od długości słabego ataku.

**PROVED — konieczne liczne kasowania w obu grach.** Załóżmy, że z $g+m'B$ istnieje droga $\pi$ do $j'B$ z maksymalną licznością $B$ na granicach swoich rund co najwyżej $m'+C$ i z $L$ pomocniczymi krokami kasującymi. Piszmy $P_V=P$ dla gry S i $P_V=P_{\rm L}$ dla L. Dla $m\le m'$ mamy

$$P_V(g+mB)-m\ \le\ C+2L.$$

Każde z początkowych $m'$ drzew kopii $B$, które na końcu nie ma potomka, zużywało przynajmniej jedno własne kasowanie. Usuwając $m'-m$ drzew, usuwamy więc co najmniej $m'-m-L$ końcowych tokenów. W L usunięcie źródła maksymalnego kroku może pozostawić w danej rundzie wyłącznie konwersje $X\to A$. Stanowią wtedy jedną legalną pomocniczą rundę cichą. Jeśli źródło pozostało, strażnik wykonujący krok nadal istnieje lub wymagana nieobecność strażników nadal zachodzi. Pozostawiona droga ma cel o rozmiarze co najwyżej $j'-(m'-m)+L$ i co najwyżej $L$ kasowań. Każde kasowanie usuwa jeden token, a reszta kroków utrzymuje lub zwiększa rozmiar. Rozmiar w żadnej chwili nie przewyższa zatem końcowego o więcej niż $L$. Ogranicza on również maksymalną liczność $B$, co daje tezę przez $j'\le m'+C$. Gdy $m\ge L$, można wybrać $m'-m$ drzew mających potomka końcowego i poprawić prawą stronę do $C+L$.

Jeśli więc $P_V(g+mB)-m=d$ jest duże, a przy większym $m'$ możliwa jest nadwyżka najwyżej $C$, **każda** droga z tego większego źródła o takim koszcie musi wykonać co najmniej $(d-C)/2$ kasowań. W szczególności jednolite ograniczenie liczby kasowań na tanich przebiegach wyklucza naprzemienne dowolnie wysokie i ograniczone nadwyżki. Warunek dotyczy liczby faktycznie wykonanych pomocniczych przepisów z pustym wynikiem. Ciche usunięcia wykonywane przez Duplikatora po rozbieżności gór nie spełniają tej funkcji.

**OPEN.** Nie ustalono analogicznej projekcji minimalnych kosztów w dowolnej BPP ani przykładu przeplotu w wariancie z nieograniczenie licznymi kasowaniami. W dowodzie dla badanej klasy cele wszystkich odpowiedzi o zgodnej górze ogranicza jedna maksymalna odpowiedź. Istnienie globalnej rangi PA w każdej H10 obala osobny [dowód z maszyn resetujących](../lemmas/brak-globalnej-rangi-006.md).
