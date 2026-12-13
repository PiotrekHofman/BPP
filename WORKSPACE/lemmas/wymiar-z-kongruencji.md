# Jeden wektor na poziom aproksymacji

**Cel.** Zaostrzyć ograniczenie K2 dla zwykłej słabej bisymilarności. Poniższe rangi są abstrakcyjne. Dowód wykorzystuje kongruencje $R^L_\beta$ w grze ze słabymi atakami i słabymi odpowiedziami i działa także bez H10.

**PROVED.** Dla gramatyki o $d\ge1$ typach i każdej pary nierównoważnej

$$e_L(p,q)<\omega^d,\qquad e_S(p,q)<\omega^{d+1}.$$

W szczególności istnieją globalne rangi o wartościach leksykograficznych w $\mathbb N^d$ dla L i $\mathbb N^{d+1}$ dla S, bez założenia PA. W L mamy nawet $e_L(p,q)\le\omega^{d-1}\cdot\max(|p|,|q|)$, gdzie $|p|$ jest sumą liczności.

**Dowód.** Uporządkujmy konfiguracje najpierw według sumy liczności, potem leksykograficznie. Jest to dobry porządek $\prec$ zachowywany przez dodanie tego samego wektora. Dla kongruencji $R$ niech $I(R)$ będzie zbiorem konfiguracji mających w swojej klasie ściśle mniejszego przedstawiciela. Zbiór ten jest domknięty w górę współrzędnie. Jeżeli $R'\subsetneq R$ są kongruencjami, to $I(R')\subsetneq I(R)$. Istotnie, wybierzmy parę równoważną w $R$ i rozdzieloną w $R'$. Minimalni przedstawiciele obu jej klas $R'$ są różni, ale nadal równoważni w $R$. Większy z nich należy do różnicy $I(R)\setminus I(R')$.

Ustalmy $\alpha=e_L(p,q)$. Dla każdego $\beta\le\alpha$ przejście od $R^L_\beta$ do $R^L_{\beta+1}$ jest ścisłe. Wcześniejsza równość byłaby punktem stałym operatora gry i uniemożliwiałaby późniejszy spadek. Każdy z tych poziomów jest kongruencją i relacją równoważności, gdyż obie strony używają słabych krawędzi. Wybierzmy $w_\beta\in I(R^L_\beta)\setminus I(R^L_{\beta+1})$. Przy $\beta=\alpha$ stosujemy konstrukcję z poprzedniego akapitu właśnie do pary $p,q$, zatem $|w_\alpha|\le\max(|p|,|q|)$. Dla $\gamma<\beta$ zachodzi

$$w_\beta\in I(R^L_{\gamma+1}),\qquad w_\gamma\notin I(R^L_{\gamma+1}),\qquad w_\beta\nleq w_\gamma.$$

Ostatni wniosek wynika z domknięcia w górę, a nie z porównania w $\prec$.

Weźmy drzewo skończonych ciągów ściśle malejących liczb porządkowych zaczynających się od $\alpha$. Węzeł kończący się na $\beta$ ma wysokość $\beta$ i otrzymuje etykietę $w_\beta$. Późniejsza etykieta na gałęzi nigdy nie dominuje wcześniejszej. Po odczytaniu korzenia wszystkie dopuszczalne dalsze wektory pokrywa $|w_\alpha|$ warstw wymiaru $d-1$: w jednej współrzędnej $i$ ustalamy wartość mniejszą od $(w_\alpha)_i$. Ogólnie po odczytaniu etykiety leżącej w wybranej warstwie wymiaru $j$ zastępujemy tę warstwę takimi warstwami wymiaru $j-1$ dla każdej jej swobodnej współrzędnej. Dla $j=0$ tylko usuwamy warstwę. Pozostałe warstwy zachowujemy, więc pokrycie nadal wystarcza dla wszystkich możliwych kontynuacji. Przy licznościach warstw $c_j$ wielomian porządkowy $\sum_{j=d-1,\ldots,0}\omega^j c_j$ ściśle maleje w dół drzewa, niezależnie od nakładania się warstw. Jego wartość po korzeniu, $\omega^{d-1}|w_\alpha|$, ogranicza wysokość korzenia. Daje to oba oszacowania dla L. Przejście $R^S_{\omega\cdot\beta}\subseteq R^L_\beta$ i kodowanie poziomu przez jego współczynniki pochodzą z R1–R2. [Dowód przejścia do S](rangi.md) · [Kongruencja aproksymant L i wcześniejsze ograniczenie na parach wektorów, lematy 4–6 Harwooda, Mollera i Setzera](https://csetzer.github.io/articles/csl2006BisimulationApproximants.pdf)

**Zakres.** Wektor świadek przypisany jest całemu poziomowi. Nie musi być celem żadnego ruchu z badanej pary. Z twierdzenia nie otrzymujemy formuły PA obliczającej poziom ani strategii przyjmującej jako pamięć wyłącznie ten wektor. Rozumowanie o minimalnych przedstawicielach nie stosuje się bezpośrednio do kolejnych $R^S_\beta$, dla których potrzebna przechodniość nie jest zagwarantowana.
