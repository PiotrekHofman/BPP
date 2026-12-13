# Koszt wyłączenia odczytu po wielokrotnej rezerwacji

**Cel iteracji.** Sprawdzić, czy wspólny proces sterujący może ukryć drugą rezerwację, jeśli rezerwacje i wolne jednostki można ostatecznie zużyć. Rozważamy zwykłą słabą bisymilarność bez rozróżniania rozbieżności cichych. Punktem wyjścia jest [dowód dla rezerwacji i wolnego zapasu](<../../EXAMPLES/Generatory ciche i stabilizacja potęg w BPP.tex>), zwłaszcza ostatnia sekcja.

## Koszt dotarcia do stanu bez odczytu

**PROVED — addytywny niezmiennik.** Niech \(\Delta,H\) będą zbiorami widocznych etykiet jednej skończonej gramatyki BPP. Każdej etykiecie w \(\Delta\) przypiszmy wagę \(w(a)\in\mathbb N\), a \(\tau\) wagę zero. Ze stanu końcowego ma nie być dostępna żadna słaba akcja z \(H\), czyli nawet po cichym prefiksie ma nie być reguły z etykietą w \(H\). Niech \(\kappa(x)\) będzie najmniejszym kosztem skończonego wykonania z \(x\) używającego wyłącznie \(\Delta\cup\{\tau\}\) do takiego stanu. Uwzględniamy wykonanie puste. Przy braku wykonania wartością jest \(\infty\). Wtedy
\[
 x\approx y\ \Longrightarrow\ \kappa(x)=\kappa(y),
 \qquad \kappa(x+y)=\kappa(x)+\kappa(y).
\]
Obowiązuje \(a+\infty=\infty\), również dla \(a=\infty\).

**Dowód.** Dowolne skończone wykonanie jednej strony Duplikator może dopasować przy tych samych etykietach widocznych, kończąc w stanie bisymilarnym. Wykonanie dopasowane ma ten sam koszt. Gdy ze stanu końcowego jednej strony dostępna jest słaba akcja z \(H\), Spoiler może ją wybrać, toteż musi być dostępna również ze stanu drugiej strony. Stąd identyczność kosztów minimalnych w obu kierunkach.

W zwykłym BPP każdy krok przepisuje jeden token. Dowolne wykonanie z \(x+y\) rozkłada się według pochodzenia tokenów na wykonania z \(x\) i \(y\). Stan końcowy jest sumą ich końców. Słaba akcja z \(H\) jest dostępna z sumy dokładnie wtedy, gdy jest dostępna z co najmniej jednego składnika. W jedną stronę zostawiamy drugi składnik bez ruchu, w przeciwną rzutujemy cichy prefiks i pierwszy krok z \(H\) na przodków jego wykonawcy. Jeśli suma dotarła do wymaganego stanu, oba składniki też tam dotarły, a ich koszty sumują się. Odwrotnie, dwa wykonania o minimalnych skończonych kosztach można wykonać kolejno na odpowiednich składnikach. Rzut rozstrzyga też przypadek, w którym co najmniej jeden składnik ma koszt nieskończony. ∎

**PROVED — obliczalność.** Dla danego typu \(X\) można obliczyć \(\kappa(X)\). Najpierw wyznaczamy typy, z których słabo dostępna jest akcja w \(H\). Zaczynamy od typów mających regułę z \(H\) i dodajemy każdy typ z cichą regułą, której prawa strona zawiera typ już oznaczony. Indukcja po długości cichego prefiksu i jednorodzicowość reguł uzasadniają ten test.

Typ nieoznaczony może być liściem o koszcie zero. Dla dowolnego typu dopuszczamy również rozwinięcie przez regułę \(X\xrightarrow{a}\alpha\) z \(a\in\Delta\cup\{\tau\}\), o koszcie \(w(a)\) plus suma kosztów dzieci. Drzewo ma po jednym dziecku na token prawej strony, także przy powtarzającym się typie. Rozwinięcie do pustej prawej strony nie wymaga dzieci. Lasy takich drzew są dokładnie wykonaniami prowadzącymi do dopuszczalnych końców, z dokładnością do kolejności przeplatania kroków niezależnych.

Spośród drzew o minimalnym koszcie skończonym wybieramy drzewo z najmniejszą liczbą węzłów. Na żadnej gałęzi nie ma dwóch wystąpień tego samego typu. W przeciwnym razie można górne poddrzewo zastąpić dolnym, zachowując poprawność, nie zwiększając kosztu i zmniejszając liczbę węzłów. Wystarczy więc przeszukać drzewa z co najwyżej tyloma węzłami na gałęzi, ile jest typów. Brak drzewa oznacza koszt nieskończony. Pierwsze twierdzenie przenosi wynik na każdy skończony multizbiór. ∎

## Co wyklucza to w grze

**PROVED — wspólne sterowanie.** Niech \(N\ge2\), \(S\) będzie konfiguracją jednostki zarezerwowanej, \(C\) konfiguracją wolnej jednostki, a \(K\) wspólnym sterowaniem. Gdy \(\kappa(K)<\infty\) i \(\kappa(S)<\infty\), z
\[
       K+NS\approx K+S+(N-1)C
\]
wynika \(\kappa(S)=\kappa(C)\). Istotnie, lewa strona ma skończony koszt, więc także \(\kappa(C)<\infty\). Od obu kosztów odejmujemy \(\kappa(K)+\kappa(S)\) i dzielimy przez \(N-1\). Dla ustalonych, być może różnych sterowań \(K,L\) o kosztach skończonych ten sam wniosek wynika z \(K+NS\approx L+S+(N-1)C\) dla **dwóch** różnych \(N\ge2\) i przy skończonym \(\kappa(S)\), przez odjęcie równań dla tych \(N\). Koszt nieskończony po stronie powielanego \(S\) nie daje prawa skracania.

**DISPROVED — pominięcie założenia \(\kappa(S)<\infty\).** Dla \(S\xrightarrow hS,\ S\xrightarrow dS,\ C\xrightarrow hC,\ C\xrightarrow d0\), przy \(H=\{h\},\Delta=\{d\},w(d)=1\) zachodzi \(\kappa(S)=\infty\) i \(\kappa(C)=1\). Mimo to \(2S\approx S+C\). Relacja łącząca dowolne dwie konfiguracje zawierające co najmniej jedno \(S\) jest bisymulacją. Taki składnik przetrwa każde wykonanie, a sam może dopasować zarówno \(h\), jak i \(d\).

**PROVED — przypadek rozdzielający mimo skończoności obu kosztów.** Weźmy reguły
\[
 S\xrightarrow hS,\quad S\xrightarrow dS,\quad S\xrightarrow d0,\qquad
 C\xrightarrow hC,\quad C\xrightarrow dC,\quad C\xrightarrow dS,\qquad
 K\xrightarrow hK,\quad K\xrightarrow z0 .
\]
Dla \(H=\{h\}\), \(\Delta=\{d,z\}\), \(w(d)=1,w(z)=0\), mamy \(\kappa(S)=1,\ \kappa(C)=2,\ \kappa(K)=0\). Dla \(N\ge2\) koszty porównywanych pozycji z \(K\) to \(N\) i \(2N-1\). Wprost w grze Spoiler usuwa \(K\) przez \(z\), następnie usuwa wszystkie \(S\) przez \(N\) kroków \(d\) z lewej. Po prawej pozostał co najmniej jeden wykonawca \(h\), więc Spoiler zmienia stronę i wygrywa. Wcześniejszy warunek, według którego żadna seria \(d\) nie wyłącza \(h\) z \(C\), tu nie zachodzi. Również sterowanie początkowo samo umożliwia \(h\).

**DISPROVED — zupełność tych niezmienników.** Równość wszystkich kosztów \(\kappa\) nie implikuje słabej bisymilarności. W gramatyce bez \(\tau\) niech \(P\) ma trzy przejścia \(a\) do \(B,C,D\), a \(Q\) dwa przejścia \(a\) do \(B,C\). Jedyne reguły z \(B,C,D\) to \(B\xrightarrow b0,\ C\xrightarrow c0,\ D\xrightarrow b0,\ D\xrightarrow c0\). Wykonania zaczynające się od dwóch wspólnych gałęzi można dokładnie skopiować. Jeśli ścieżka użyła dodatkowej gałęzi do \(D\) i zakończyła się już po \(a\), brak akcji z \(H\) w \(D\) pociąga ich brak w \(B\). Jeśli po \(a\) wykonała jeszcze \(b\) lub \(c\), wybieramy odpowiednio gałąź do \(B\) lub \(C\), co daje te same etykiety, koszt i koniec \(0\). Stąd dla każdych \(\Delta,H,w\) mamy \(\kappa(P)=\kappa(Q)\). Spoiler może jednak zagrać \(P\xrightarrow aD\) i spośród \(b,c\) wybrać tę literę, której zabrakło w odpowiedzi z \(Q\). Przykład wyklucza strategię dowodu zupełności opartą wyłącznie na dodawaniu kolejnych takich kosztów.

**OPEN.** Nie wiadomo, jak zapewnić prawidłowe działanie jednej instrukcji, gdy jej wykonanie zależy od wspólnego stanu sterownika i aktualnej dostępności jednostki. Powyższy test odrzuca konkretne pary kodów dla rezerwacji, ale zgodność kosztów nie certyfikuje poprawnego dopasowania wszystkich odpowiedzi.
