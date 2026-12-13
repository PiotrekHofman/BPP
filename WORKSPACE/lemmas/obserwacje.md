# Obserwacja po wyczerpaniu dostępnych instrukcji

**Cel iteracji 2026-12-12.** Sprawdzić dowód rozstrzygalności dla obserwowalnych liczników oraz ustalić, czy nieodwracalna zmiana typu generatora zawsze niszczy metodę. Zakres obejmuje zwykłą słabą bisymilarność skończonych gramatyk BPP na skończonych multizbiorach.

## Podstawa i audyt

**PROVED — kryterium skończonych odpowiedzi.** Niech \(\sim_\alpha\) oznacza aproksymanty ze słabymi ruchami obu stron, z przecięciem na granicach, a \(M\) relację wzajemnej cichej osiągalności. Jeżeli funkcja \(F\) ma efektywny graf w arytmetyce Presburgera, \(x\sim_\omega y\) wymusza \(F(x)=F(y)\), a dla wszystkich \(q,\ell,u\) słabe cele z \(q\) po \(\ell\) o wartości \(F(u)\) zajmują skończenie wiele klas \(M\), to \(\approx=\sim_{\omega\cdot2}\) i słaba bisymilarność w tej klasie jest rozstrzygalna. Indeks nie musi być najmniejszy dla każdej gramatyki.

Sprawdzono cztery zależności w dowodzie. Po pierwsze, dwaj członkowie klasy \(M\) są bisymilarni i można zakończyć słabą odpowiedź w jej kanonicznym reprezentancie. Po drugie, minimalizacja najpierw sumy współrzędnych, następnie porządku leksykograficznego daje presburgerowską definicję reprezentanta, więc ograniczoność ich rozmiarów jest rozstrzygalna. Po trzecie, dla \(E=\ker F\) i obustronnego operatora słabego dopasowania \(L\) relacje \(R_0=E,\ R_{h+1}=E\cap L(R_h)\) maleją i są niezmiennicze przy zastąpieniu celu stanem bisymilarnym. Wystarczy zatem ustalić **jeden atak**: spośród skończenie wielu reprezentantów w jego włóknie jeden pasuje na nieograniczenie wielu poziomach, a przez zagnieżdżenie na wszystkich. Daje to bisymulację \(\bigcap_h R_h\). Po czwarte, \(\sim_{\omega+h}\subseteq R_h\) daje globalną granicę. Przeszukiwanie presburgerowskich \(R_h\) półrozstrzyga wynik ujemny, a standardowa enumeracja presburgerowskich bisymulacji półrozstrzyga wynik dodatni. Test skończoności włókien nie sprawdza założenia obserwowalności \(F\); przy każdym nowym wyborze \(F\) wymaga ono dowodu. [Pełny dowód źródłowy, pierwsza sekcja](../../EXAMPLES/Obserwowalne%20liczniki%20i%20s%C5%82aba%20bisymulacja%20BPP.tex) · [Hofman i Totzke, wstęp oraz lemat 3.6](https://arxiv.org/abs/1208.2751)

**PROVED — ostrość.** Sprawdzono przykład kończący tę samą notatkę. Dla \(C\xrightarrow a0,\ C\xrightarrow{\tau}0,\ H\xrightarrow{\tau}H+C,\ H\xrightarrow{\tau}0,\ Y\xrightarrow{\tau}Y+C,\ Y\xrightarrow b0\) prawa strona \(mY\) nie może cicho zgubić żadnego \(Y\). Gdy po \(b\) zostaje jeszcze \(Y\), wszystkie dodatkowe \(C\) można w obie strony uzgodnić cicho. Dla \(m=1\) odpowiedzi z \(Y\) na \(b\) dają tylko skończone \(iC\), podczas gdy \(H+Y\) może wybrać \(H\). Z \(H\sim_k iC\) dokładnie dla \(k\le i\) wynika pierwszy przegrany poziom \(\omega+1\). Dla \(m>1\) zarówno po \(a\), jak i po \(\tau\) należy jeszcze dopasować tę samą parę na poprzednim poziomie, a po \(b\) dodatkowo parę o indeksie \(m-1\). Pierwsza porażka przypada więc na \(\omega+m\). Te pary dają dolną granicę dla jednej ustalonej gramatyki; poprzednie kryterium z prywatnym odczytem \(a\) daje górną. [Pełny dowód, sekcja „Ostrość granicy w jednej gramatyce”](../../EXAMPLES/Obserwowalne%20liczniki%20i%20s%C5%82aba%20bisymulacja%20BPP.tex)

## Nieodwracalna zmiana generatora

Badamy jedną gramatykę z dokładnie następującymi regułami:

\[
C\xrightarrow a0,\quad C\xrightarrow{\tau}0,\quad
T\xrightarrow{\tau}T+C,\quad T\xrightarrow bY,\quad
Y\xrightarrow{\tau}H,\quad Y\xrightarrow e0,\quad H\xrightarrow{\tau}H+C.
\]

Dla słowa \(w\) i widocznej litery \(\ell\) piszemy \(V_{w,\ell}(x)\) na supremum liczb \(j\) takich, że z \(x\) można wykonać \(w\ell^j\) z dowolnymi cichymi krokami. Wyróżniamy wynik „brak”, jeśli nie można wykonać \(w\). Obserwacje służą wyłącznie do odrzucania niemożliwych odpowiedzi w obustronnej grze.

**DISPROVED — ustalona skończona lista pomiarów \(V_{w,\ell}\) wystarcza do zastosowania kryterium w tej gramatyce.** Dotyczy to każdej takiej listy, nawet dobranej po obejrzeniu gramatyki.

**Dowód.** Weźmy \(L\) ograniczające długości jej prefiksów i \(k=L+1\). Dla każdego \(n\ge L\) stan \(kY+nC\) jest słabym celem po \(b\) z jednego ustalonego \(T+(k-1)Y\). Jeżeli prefiks zawiera \(b\), nie da się go wykonać z żadnego z tych celów. Pozostałe prefiksy składają się z \(a,e\). Bez przejścia do \(H\) można wykonać cały prefiks, bo mamy co najmniej \(L\) kopii \(C\) i ponad \(L\) kopii \(Y\). Maksymalne przedłużenie przez \(e\) ma wtedy długość \(k-|w|_e\), a przez \(b\) długość zero. Przedłużenie przez \(a\) jest nieograniczone, gdyż po prefiksie pozostaje \(Y\), który można zmienić w generator \(H\). Wszystkie pomiary są więc niezależne od \(n\). Tymczasem po \(e^k\) można wykonać najwyżej \(n\) kolejnych \(a\): każdy \(Y\) musiał zostać użyty do \(e\), więc żaden nie mógł stworzyć \(H\). To daje różnicę w skończonej grze dla każdej pary różnych \(n\), a tym samym oddzielne klasy \(M\) w jednym włóknie.

**PROVED — jedna obserwacja z długością zależną od stanu przywraca rozstrzygalność tej gramatyki i granicę \(\omega\cdot2\).** Wybieramy

\[
k(x)=V_{\varepsilon,e}(x),\qquad F(x)=\bigl(k(x),V_{e^{k(x)},a}(x)\bigr).
\]

**Dowód.** Z dowolnego stanu dokładnie \(x_Y\) kolejnych \(e\) można wykonać maksymalnie. Zatem \(k(x)=x_Y\). Po wszystkich tych \(e\) maksymalna liczba kolejnych \(a\) wynosi \(x_C\), gdy \(x_T=x_H=0\), i \(\infty\) w pozostałych przypadkach. Wynika stąd jawna presburgerowska definicja \(F\). Jeżeli \(x\sim_\omega y\), to zgadzają się wszystkie ich skończone możliwości wykonania \(e^i a^j\): różnicę wykryłby ciąg \(i+j\) słabych ataków. Najpierw zgadza się więc \(k\), a potem drugi pomiar dla tej wspólnej liczby.

Dla ustalonego źródła słabego ruchu liczbę końcowych multizbiorów na typach \(T,Y,H\) ogranicza skończony zapas początkowych sterowań: żadna reguła nie zwiększa ich sumy. Przy ustalonym takim multizbiorze i ustalonym \(F\), albo znamy dokładną liczbę \(C\), albo obecne \(T\) lub \(H\) pozwala dowolnie zwiększać i zmniejszać liczbę \(C\) w tej samej klasie \(M\). Spełnione są wszystkie założenia kryterium. Wersja ze stałym prefiksem \(e\) wyjaśniała tylko przypadek jednego \(Y\); zmienny prefiks jest tu potrzebny do dowodu dla wszystkich konfiguracji.

## Rozszerzenie klasy bez nowych obserwowalnych akcji

**PROVED — kryterium lokalnego cyklu.** Zachowujemy prywatny odczyt każdego licznika i jego ciche kasowanie jako jedyną cichą regułę tego licznika. Ciche reguły sterowania mogą mieć postać \(Y\to Z+v\) lub \(Y\to v\), gdzie \(v\) jest multizbiorem liczników. Inne reguły widoczne są dowolne poza wyłącznością odczytów. W skończonym grafie cichych przejść sterowań oznaczamy krawędź multizbiorem \(v\); dodajemy punkt terminalny dla reguł bez sterowania. Załóżmy, że dla każdego \(Y,j\), jeśli z \(Y\) osiągalny jest cykl produkujący choć jeden \(C_j\), to taki cykl istnieje także w silnie spójnej składowej \(Y\). Wtedy rozstrzygalność słabej bisymilarności i granica \(\omega\cdot2\) zachodzą jednolicie dla tej klasy.

**Dowód.** Niech \(s_j(Y)\in\mathbb N\cup\{\infty\}\) będzie maksymalną sumą liczb \(C_j\) z krawędzi dowolnej skończonej drogi z \(Y\), z wartością \(\infty\) przy braku ograniczenia. Wagi są nieujemne. Wartość jest nieskończona dokładnie wtedy, gdy osiągalny jest dodatni cykl; w przypadku skończonym można usuwać cykle o wadze zero i obliczyć maksimum na drogach prostych. Przy multizbiorze sterowań \(K\) i początkowych licznościach \(n_j\) supremum kolejnych prywatnych odczytów \(a_j\) wynosi

\[
\nu_{a_j}=n_j+\sum_{Y:K(Y)>0}K(Y)s_j(Y).
\]

Każda linia pochodzenia sterowania wnosi jeden składnik. Górna granica jest osiągana w przypadku skończonym, bo można rozegrać każdą drogę oddzielnie i odczytać wszystkie wytworzone jednostki. Przy ustalonych \(K,\nu_{a_j}<\infty\) wzór wyznacza \(n_j\). Gdy \(\nu_{a_j}=\infty\), jakieś obecne \(Y\) ma \(s_j(Y)=\infty\). Z założenia można wyjść z \(Y\) na dodatni cykl i wrócić do \(Y\). Po jednym obrocie kasujemy wszystkie inne wytworzone jednostki oraz nadmiar \(C_j\). Otrzymujemy dokładnie jedno dodatkowe \(C_j\) przy tym samym \(K\), a ciche kasowanie odwraca tę zmianę. Możemy to robić dla każdej nieograniczonej współrzędnej z osobna. W czasie jednego słabego ruchu skończenie wiele \(K\) jest możliwych, gdyż w krokach cichych nie wzrasta ich suma. Dla ustalonych \(K\) i całego wektora odczytów zostaje jedna klasa \(M\). Stosujemy kryterium; hipotezę o cyklach sprawdza skończony algorytm grafowy.

Przykładem objętym rozszerzeniem jest nieodwracalny ruch \(Y\to Z+C\) do sterowania bez cichych cykli. Skończona produkcja na drodze zmienia odczyt o stałą zależną od \(K\). Czterotypowa gramatyka powyżej nie spełnia hipotezy o cyklach dla \(Y\), a mimo to ma inny, poprawny pomiar.

**OPEN.** Czy można uzyskać rozstrzygalność dla wszystkich takich cichych zmian sterowania przy zachowaniu prywatnych odczytów liczników? Warunek cyklowy jest tylko wystarczający. Oddzielny pomiar \(e^{k(x)}\) zadziałał w jednym konkretnym przykładzie.

**Decyzja do rozważenia przez kuratorów.** Warto pokazać człowiekowi różnicę między wykrywaniem nieskończonej produkcji a odzyskaniem liczby odłożonych jednostek po wyczerpaniu dostępnych wyjść. Techniczne rozbicie dowodu na graf silnie spójnych składowych może pozostać w WORKSPACE.
