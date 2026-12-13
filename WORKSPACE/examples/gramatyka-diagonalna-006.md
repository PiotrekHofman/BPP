# Jedna gramatyka H10 bez rangi presburgerowskiej na nieskończonej części osi

**Cel.** Podać skończony przepis budowy jednej gramatyki, w której Spoiler ma swobodny wybór ruchów i wygrywa z każdego punktu określonej półprostej, lecz każdy certyfikat PA w dowolnym skończonym wymiarze obejmuje na niej jedynie skończenie wiele punktów. Przepis korzysta z kompilacji maszyn z resetami do zwykłej słabej bisymulacji. Poniżej podajemy samodzielny kompilator niekończenia do nieograniczoności na granicach cyklu, sprawdzamy parametry drugiej kompilacji i wskazujemy konkretny program, którego kod należy przetłumaczyć. Wybór kodowania programów zmienia otrzymaną gramatykę i zachowuje wszystkie wnioski. [Pełna tabela reguł kompilacji do BPP](../proof_attempts/maszyny-resetujace-006.md)

## 1. Z programu deterministycznego do obserwacji w maszynie z resetami

**PROVED.** Z deterministycznego programu licznikowego $P$ zaczynającego od zerowych liczników można efektywnie wyznaczyć skończoną niedeterministyczną maszynę z resetami $T(P)$, jej stan obserwacji $q_o$ i jeden licznik $B$ takie, że

$$P\text{ działa bez końca}
\quad\Longleftrightarrow\quad
\forall n\in\mathbb N\;\exists v\quad
(q_{\rm in},0)\longrightarrow^*(q_o,v),\quad v(B)\ge n.$$

Maszyna $P$ ma $s\ge1$ liczników. Dopuszczamy inkrement, zmianę stanu bez operacji, rozgałęzienie „przy zerze idź do $j$, inaczej odejmij jeden i idź do $k$” oraz stan zatrzymania bez dalszego kroku. Jest to zwykły model programu uniwersalnego. Jedną iteracją symulacji nazywamy jedną instrukcję programu. Symbol $B$ oznacza pojemność na granicy cyklu. Inne liczniki maszyny $T(P)$ to paliwo $F$, zużyte paliwo $U$ oraz, dla każdego $1\le i\le s$, licznik $x_i$ i jego dopełnienie $y_i$. Maszyna używa tylko inkrementacji, dekrementacji blokowanej przy zerze, resetu do zera i zmian skończonego sterowania bez operacji. Każde żądanie wykonania kilku operacji w poniższej instrukcji rozwijamy do odrębnych stanów pośrednich. Taki stan pozwala jedynie kontynuować daną instrukcję; nie ma w nim wyjścia awaryjnego ani przejścia do $q_o$.

**Konstrukcja cyklu.** W stanie granicznym $q_b$ jedynym potencjalnie niezerowym licznikiem jest $B=m$. Początek całej maszyny to ten stan z $m=0$. Z $q_b$ można przejść bez zmiany liczników do świeżego $q_o$ bez wyjść albo rozpocząć następujący cykl.

1. W fazie rozdzielania dowolnie wiele razy zmniejsz $B$ o jeden i zwiększ o jeden każdy z $F,y_1,\ldots,y_s$. Przy wyjściu z fazy wyzeruj $B$ i ustaw sterowanie w stanie początkowym $P$. Jeśli wykonano $t$ pełnych obrotów, to $t\le m$, $F=y_i=t$ dla wszystkich $i$, a $x_i=U=B=0$.
2. Na granicy każdej instrukcji symulowanego programu można skończyć symulację. Wtedy wyzeruj niewykorzystane $F$ i przejdź do grupowania. Można też wykonać jedną instrukcję $P$, jeśli ma ona wyjście. Wpierw zmniejsz $F$ o jeden i zwiększ $U$ o jeden. Symulując inkrementację $i$, przesuń jedną jednostkę z $y_i$ do $x_i$. W rozgałęzieniu wybierz niedeterministycznie gałąź dodatnią lub zerową. Dodatnia przesuwa jednostkę z $x_i$ do $y_i$ z wymaganą dekrementacją. Zerowa stosuje reset $x_i:=0$, pozostawiając $y_i$ bez zmiany. Przejdź do stanu docelowego wybranej instrukcji. Czysta zmiana stanu zużywa jednostkę paliwa tak samo jak inne instrukcje. Po dojściu do stanu zatrzymania $P$ można tylko skończyć symulację.
3. W fazie grupowania można powtarzać pełne obroty. Zmniejsz $U$ o jeden i dla każdego $i$ wybierz jedną jednostkę z $x_i$ lub $y_i$ i usuń ją. Dopiero po ostatnim usunięciu zwiększ $B$ o jeden. Kończąc grupowanie na granicy pełnych obrotów, wyzeruj $F,U$ i wszystkie $x_i,y_i$, zwiększ $B$ jeszcze o jeden i przejdź do $q_b$. Nie ma możliwości dodania tej ostatniej jednostki dwa razy w jednym cyklu. Brak jednostki na którymkolwiek wybranym dekrementowanym liczniku blokuje rozpoczętą instrukcję, zanim sterowanie dotrze do granicy cyklu.

**Dowód.** Rozpatrzmy dowolny powrót z $q_b$ do $q_b$ bez pośredniego $q_b$. Niech $t$ będzie liczbą ukończonych obrotów rozdzielania, $l$ liczbą wykonanych instrukcji symulacji, a $h$ liczbą pełnych obrotów grupowania. Mamy

$$h\le l\le t\le m,\qquad B_{\rm nowy}=h+1.$$

Tuż przed grupowaniem $x_i+y_i=t-\delta_i$, gdzie $\delta_i$ jest sumą utraconych jednostek $x_i$ na wszystkich fałszywych testach zera w tej fazie. Zwykłe przesunięcia zachowują sumę pary. Dodatkowo $h\le t-\delta_i$ dla każdego $i$. Zatem $B_{\rm nowy}=m+1$ wymaga jednocześnie $h=l=t=m$ i $\delta_i=0$ dla wszystkich $i$. Wówczas każdy wybrany test zera był prawdziwy. Przy próbie gałęzi dodatniej z zerowego $x_i$ dekrementacja zablokowałaby drogę. Liczniki $x_i$ były początkowo zerowe, więc wykonano rzeczywiste pierwsze $m$ kroków deterministycznego $P$.

Odwrotnie, jeśli $P$ może wykonać $m$ kroków, rozdzielamy całe $m$ i wybieramy przez $m$ instrukcji jego wierny przebieg. Po $j<m$ instrukcjach każdy licznik $x_i$ ma wartość co najwyżej $j$, bo wszystkie startowały z zera i w instrukcji można zwiększyć konkretny licznik najwyżej o jeden. Więc wymagane inkrementacje mają dostępne dopełnienie, testy zerowe nie tracą jednostek i na końcu $U=x_i+y_i=m$ dla wszystkich $i$. Można pogrupować pełne $m$ jednostek i wrócić z $m+1$. Działa to również przy $m=0$. Ewentualne wcześniejsze wyjścia lub świadomie złe wybory w grupowaniu mogą jedynie zmniejszyć $h$.

Jeśli $P$ nie kończy, można więc kolejno dojść do wszystkich $m$. Jeżeli po $H$ instrukcjach kończy, to żaden ukończony cykl rozpoczęty z $m>H$ nie zwiększy $m$. Z każdego $m\le H$ przechodzi się do wartości najwyżej $H+1$. Indukcyjnie w $q_b$ i w jedynym osiągalnym z niego stanie obserwacji $q_o$ zachodzi $B\le H+1$. Nie ma znaczenia, czy pewna niedokończona instrukcja utknęła w środku, gdyż nie prowadzi wtedy do $q_o$. W rzeczywistości największa osiągalna wartość na granicy wynosi w tym przypadku dokładnie $H+1$ przez powtarzanie uczciwych cykli. To dowodzi równoważności bez powoływania się na zupełność jakiegokolwiek problemu ograniczoności.

## 2. Jeden parametr osi w jednej gramatyce

**EMPIRICALLY SUPPORTED — kontrola części 1.** Dla wszystkich 576 programów z dwoma licznikami, dwoma stanami rozkazowymi i jednym stanem zatrzymania, złożonych z inkrementacji i rozgałęzień opisanych wyżej, sprawdzono cykle o $m=0,\ldots,6$. Program testujący uwzględnia każdą początkową wielkość podziału, wszystkie dopuszczalne gałęzie testów, wcześniejsze wyjście i największą możliwą liczbę pełnych grup dla otrzymanego stanu. We wszystkich 4032 próbach możliwość powrotu z $m+1$ zgadzała się z wykonalnością $m$ prawdziwych instrukcji. [Skrypt](../experiments/zasobnik_diagonalny.py)

**PROVED.** Niech $G(P)$ będzie gramatyką otrzymaną z $T(P)$ przez kompilację z tabeli reguł odwróconego programu. Niech $Q=Q_{q_o}$ będzie jego początkowym odwróconym sterowaniem, a $X_B$ tokenem zapotrzebowania na $B$. W tej samej gramatyce dla każdego $n\ge0$ zachodzi

$$z_n=(A+Q+nX_B,\;Q+nX_B),\qquad
z_n\notin{\approx}\ \Longleftrightarrow\
\exists v\quad(q_{\rm in},0)\to^*(q_o,v),\quad v(B)\ge n.$$

**Sprawdzenie parametru.** W rachunku minimalnego zapotrzebowania zaczynamy od wektora mającego $n$ na pozycji $B$ i zero poza nią. Górny stożek o tej podstawie jest dokładnie warunkiem po prawej. Tabela poprzedników jednego stożka przez wskazaną instrukcję pozostaje bez zmian. Po odwróceniu wszystkich instrukcji trzeba osiągnąć zapotrzebowanie zerowe w wejściowym stanie maszyny. Opcjonalność zmniejszenia nie zmienia tej możliwości dzięki przejściu na tej samej ścieżce do składowo mniejszych zapotrzebowań. W kompilacji BPP dowód kierunku od przebiegu korzysta ze zgodnej wspólnej góry stron i dolnej różnicy jednego $A$. Oba warunki zachodzą dla $z_n$. W kierunku przeciwnym początkowy niezmiennik $l+\#P_{\rm znacznik}=0$, pojedynczość sterowania i brak pomocniczych znaczników również zachodzą przy dowolnym $n$. Końcowy atak nadal wymaga usunięcia wszystkich liczników. To dokładnie opis przebiegu od zapotrzebowania $n$ do zerowego. Obie implikacje nie zakładają, że $n$ jest znany podczas budowy gramatyki. [Rozpisane reguły i obrona przed nieprzewidzianymi atakami](../proof_attempts/maszyny-resetujace-006.md)

## 3. Skończony przepis diagonalny

**Definicja.** Ustalamy dowolną zwykłą efektywną numerację programów ze zmienną całkowitą na wejściu i uniwersalny model programów licznikowych. Istnieje całkowita procedura, która z $x$ produkuje tekst deterministycznego programu licznikowego $P_x$, uruchamianego z zerowych liczników i symulującego program o kodzie $x$ na wejściu $x$. Dane wejściowe można wpisać w program jako skończony prefiks inicjalizujący. Dla niepoprawnego kodu wybieramy ustalone zachowanie domyślne. Początkowa inicjalizacja wchodzi do całkowitej liczby wykonanych instrukcji $P_x$. Nie wymaga się żadnego ograniczenia czasu kompilacji poza jej zakończeniem.

Dla otrzymanego $G(P_x)$ i jego osi niech $\mathcal C(x)$ oznacza istnienie wymiaru $k\ge1$ i poprawnego certyfikatu PA gry L w $\mathbb N^k$, którego dziedzina zawiera $z_n$ dla nieskończenie wielu $n$. Tę własność można półrozstrzygać jednolicie. Wyliczamy $k$ i formuły możliwego grafu. Rzut na dziedzinę, funkcyjność, legalność słabego ataku z jednej lub drugiej strony, uniwersalny warunek dla słabych odpowiedzi i porównanie leksykograficzne są warunkami PA. Do zdania sprawdzanego algorytmem PA dodajemy

$$\forall b\ \exists n\ge b\quad z_n\in\operatorname{dom}(r).$$

Poprawność jednego certyfikatu gwarantuje wygraną w każdym jego punkcie przez dobre ufundowanie ścisłego porządku leksykograficznego w ustalonym skończonym wymiarze. Zatem z części 1 i 2

$$\mathcal C(x)\quad\Longrightarrow\quad P_x\text{ nie kończy}.$$

**Konstrukcja jednej gramatyki.** Weźmy następujący zwykły program $D$ o jednym argumencie. Na wejściu $x$ kompiluje skończony tekst $P_x$ (nie uruchamia go), buduje $T(P_x)$ i $G(P_x)$, a następnie prowadzi powyższe wyliczanie. Zatrzymuje się wyłącznie po znalezieniu poprawnego certyfikatu o nieskończonym przecięciu z osią. Niech $d$ będzie kodem tekstu tego właśnie programu, a szukaną gramatyką niech będzie

$$G_*=G(P_d).$$

Tekst $D$ nie zawiera liczby $d$. Jedynie zewnętrzna konstrukcja $G_*$ podstawia ten kod jako dane. Do zbudowania $G_*$ trzeba wykonać skończone kompilacje, nie trzeba czekać na wynik $D(d)$.

**PROVED.** Program $P_d$ zatrzymuje się dokładnie wtedy, gdy $D(d)$ się zatrzymuje, czyli dokładnie wtedy, gdy $\mathcal C(d)$. Gdyby tak było, wykazana implikacja wymuszałaby niekończenie $P_d$. Stąd $\neg\mathcal C(d)$ i $P_d$ nie kończy. Z części 1 i 2 wnioskujemy, że każdy $z_n$ jest nierównoważny. Każdy certyfikat PA gry L dowolnego skończonego wymiaru obejmuje jednak na tej osi jedynie skończenie wiele indeksów. To samo zachodzi w S, bo silne ataki są dopuszczalne w L z tymi samymi odpowiedziami. W szczególności nie istnieje w żadnym wariancie globalna ranga PA. Typy i reguły w $G_*$ są raz ustalone, wolne od parametru $n$. Wybór następujących po sobie ruchów Spoilera jest w grze swobodny.

**Zakres.** Jest to konstrukcja algorytmiczna za pomocą kompilatorów, bez ręcznego rozwinięcia wynikowego alfabetu i listy produkcji. Wszystkie konfiguracje w grze są skończone. Każdy pojedynczy $z_n$ w H10 nadal ma własny certyfikat na skończonym drzewie wygrywającej strategii. Problem dotyczy objęcia nieskończenie wielu $z_n$ jednym certyfikatem. Każda instancja punktowego pytania o słabą bisymilarność w H10 pozostaje rozstrzygalna.
