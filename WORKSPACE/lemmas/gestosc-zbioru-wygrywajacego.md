# Wyciski zachowujące bisymilarność: jednostajne ograniczenie dziur w kontekstach

## Zakres, definicje i pochodzenie

**Decyzja metodologiczna.** Badamy zwykłą słabą bisymilarność skończonych konfiguracji jednej skończonej gramatyki BPP, bez dodatkowych założeń o normowaniu lub regułach cichych. Nie badamy czasu strategii. Przeczytano AGENTS, charter i całą KNOWLEDGE oraz wskazane niżej wcześniejsze opracowania. Edytowany jest wyłącznie niniejszy plik.

**Definicje.** Niech $d\ge1$, $B(p,q)\iff p\approx q$, $B_p=\{q:p\approx q\}$, $\mathbf1=(1,\ldots,1)$, a $e_i$ oznacza wektor jednostkowy. Porządek $\le$ jest współrzędny. Definiujemy własne pojęcie *kontekstów zachowujących równoważność zamiany*:

$$C_{p,q}=\{c\in\mathbb N^d:B(p+c,q+c)\},\qquad C_{X,\beta}=\{c:c+X\approx c+\beta\}.$$

W drugim zapisie $X$ jest tokenem, a $\beta$ ustaloną konfiguracją; jeśli chcemy zamiany na niższe typy, dodatkowo ograniczamy jej nośnik. Nie zakładamy, że zamiana jest regułą lub ścieżką gramatyki. Dla $K\in\mathbb N$ piszemy $\pi_K(c)_i=\min(c_i,K)$.

**Rozróżnienie terminologiczne.** [Redukcja do wycisku i uwaga „Terminologia”](../proof_attempts/stozki.tex) dotyczą par $(c+X,c+\beta)$ o **nierównoważnych, normalnych stronach i skończonym poziomie rozróżnienia**, przy cichym kasowaniu i uporządkowanych regułach cichych. Nie są to pary wygrywające Duplikatora. Tamtejsze $\mathcal E_C$ obejmuje nierównoważne pary wysokiego poziomu. Własne $C_{X,\beta}$ powyżej opisuje przeciwny przypadek: zamiana zachowuje $\approx$. Nie narzucamy normalności obu stron, która dla różnych konfiguracji wykluczałaby bisymilarność.

[Opracowanie o branching](../discussions/branching.tex) dotyczy bisymilarności **rozgałęziającej normowanych BPP** i wycisków przy odpowiednich jednoznacznych prefiksach. Nie przenosimy jego twierdzeń ani efektywnych ograniczeń na zwykłą słabą bisymilarność. Nasza definicja kontekstowa nie utożsamia dowolnej zamiany z kanonicznym wyciskiem CHL; por. [CHL, definicje 34 i 36](https://link.springer.com/article/10.1007/s00224-013-9505-9).

**Status i kontrola.** Główne twierdzenie i jego poniższe wnioski mają status **PROVED**. W tej nocie podano pełny dowód i sprawdzono jego kwantyfikatory. Argument ACC i wspólnego ortantu niezależnie sprawdzili Gauss i główny badacz, a pełne obcięcie współrzędne dodatkowo Euclid. Leibniz opracował niniejszą notę i rozdzielenie zakresów. Nie jest to formalizacja w systemie dowodowym. [Protokół kontroli](../logs/optymalnosc-i-gestosc-duplikatora.md)

## 1. Kongruencja i ACC

**L1 — PROVED.** $B$ jest kongruencją na $(\mathbb N^d,+)$ i jest relacją wygrywającą Duplikatora zarówno w S, jak i w L.

**Dowód przypomnienia.** Słaba bisymilarność jest relacją równoważności. Jej zachowanie po dodaniu wspólnego kontekstu wynika z relacji par $(p+r,q+r)$ dla $p\approx q$: silny ruch w $r$ kopiujemy po drugiej stronie, a ruch w $p$ dopasowujemy słabo w $q$, zachowując $r$. Atak z prawej obsługujemy symetrycznie. Dopasowanie kolejnych silnych kroków słabego ataku składa się w jedną słabą odpowiedź, także dla pustego ataku cichego. Daje to wygraną w L; odwrotnie, silne ataki są dozwolone w L. Korzystamy z konwencji bez osobnego warunku dywergencji. [Definicje i uzasadnienie S/L](rangi.md). ∎

**L2 — PROVED (ACC).** Każdy rosnący ciąg kongruencji na $\mathbb N^d$ jest od pewnego miejsca stały.

**Dowód.** Uporządkujmy wektory najpierw według sumy współrzędnych, następnie leksykograficznie. Otrzymany porządek $\prec$ jest dobry i spełnia $u\prec v\Rightarrow u+c\prec v+c$. Dla kongruencji $E$ połóżmy

$$U_E=\{x:\exists y\prec x\ (x\ E\ y)\}.$$

Zbiór $U_E$ jest domknięty w górę współrzędnie: do świadczącej pary można dodać dowolny $c$. Jeżeli $E\subseteq F$, to $U_E\subseteq U_F$. Co ważne, **ścisła inkluzja kongruencji daje ścisłą inkluzję tych zbiorów**. Przy $E\subsetneq F$ wybierzmy parę z $F\setminus E$ i najmniejszych przedstawicieli $u,v$ jej dwóch klas $E$. Są różni, są $F$-równoważni i obaj nie należą do $U_E$. Większy w porządku $\prec$ należy do $U_F$.

Dla rosnącego ciągu $E_n$ zbiory $U_{E_n}$ również rosną. Ich suma $U$ jest domknięta w górę. Z lematu Dicksona ma skończony zbiór elementów minimalnych $A$ i $U=\bigcup_{a\in A}(a+\mathbb N^d)$. Każdy $a$ pojawia się w którymś $U_{E_n}$; wybór największego z tych skończenie wielu indeksów daje $U_{E_N}=U$. Przy $A=\varnothing$ bierzemy $N=0$. Dla $n\ge N$ nie może już zachodzić $E_n\subsetneq E_{n+1}$, bo wymuszałoby to ścisły wzrost $U_{E_n}$. Zatem ciąg kongruencji stabilizuje się. ∎

To zastosowanie tego samego mechanizmu nieminimalnych reprezentantów, który występuje w [nocie o wymiarze z kongruencji](wymiar-z-kongruencji.md), ale tutaj do **rosnącego** ciągu kongruencji kontekstowych, nie malejących aproksymantów gry.

## 2. Jedna stała obcięcia dla wszystkich par i kontekstów

**G — PROVED (główne twierdzenie).** Dla każdej ustalonej kongruencji $B$ na $\mathbb N^d$, w szczególności słabej bisymilarności ustalonej BPP, istnieje $K\in\mathbb N$ takie, że

$$\boxed{\ \forall p,q,c\in\mathbb N^d\qquad B(p+c,q+c)\iff B(p+\pi_K(c),q+\pi_K(c)).\ }$$

Stała zależy wyłącznie od $B$ (a więc może być dobrana dla gramatyki), nie od $p,q,c$, kształtu $(X,\beta)$ ani wariantu S/L. Dla $d=0$ teza jest trywialna z $K=0$.

**Dowód.** Dla każdej współrzędnej $i$ rozważmy

$$E_n^i(p,q)\iff B(p+n e_i,q+n e_i),\qquad n\in\mathbb N.$$

Każda $E_n^i$ jest relacją równoważności, bo jest przeciwobrazem $B$ przez przesunięcie. Jest kongruencją: dodanie wspólnego $r$ zachowuje prawą stronę. Ponadto $E_n^i\subseteq E_{n+1}^i$ przez dodanie $e_i$. Z L2 istnieje $K_i$ takie, że $E_n^i=E_{K_i}^i$ dla **wszystkich** $n\ge K_i$, jednocześnie na **wszystkich** bazach $p,q$. Weźmy $K=\max_i K_i$.

Jeżeli $c_i>K$, włączmy pozostałe współrzędne kontekstu w bazy $p'=p+\sum_{j\ne i}c_j e_j$, $q'=q+\sum_{j\ne i}c_j e_j$. Równość relacji $E_{c_i}^i=E_K^i$ pozwala zastąpić $c_i$ przez $K$ bez zmiany prawdziwości $B$. Robimy to kolejno dla wszystkich współrzędnych, zawsze dla aktualnych baz. Wynikiem jest dokładnie $\pi_K(c)$. To dowodzi obu kierunków; kierunek od obcięcia do pełnego kontekstu wynika też bezpośrednio z kongruencji. Nie użyto semiliniowości ani jakiegokolwiek ograniczenia rang. ∎

## 3. Dokładny sens ograniczonych dziur

**G1 — PROVED (zakres: wszystkie poniższe wnioski).** Ustalmy $K$ z G. Dla każdej pary $p,q$:

1. $C_{p,q}$ jest domknięty w górę. Jego baza minimalna $A_{p,q}$ jest skończona i zawarta w $[0,K]^d\cap\mathbb N^d$, a $C_{p,q}=\bigcup_{a\in A_{p,q}}(a+\mathbb N^d)$.
2. Jeśli $C_{p,q}\ne\varnothing$, to zawiera **ten sam ortant** $K\mathbf1+\mathbb N^d$. W szczególności każdy blok $c+\{0,\ldots,K\}^d$ spotyka $C_{p,q}$, a $\operatorname{dist}_\infty(c,C_{p,q})\le K$ dla każdego $c\in\mathbb N^d$.
3. Jeśli $C_{p,q}\ne\varnothing$, to dla całkowitego $M\ge K$ zachodzi

   $$\frac{|C_{p,q}\cap\{0,\ldots,M\}^d|}{(M+1)^d}\ \ge\ \left(\frac{M-K+1}{M+1}\right)^d.$$

   Zatem każdy niepusty $C_{p,q}$ ma gęstość **1** w tych kostkach. Oszacowanie jest wspólne dla wszystkich niepustych włókien kontekstowych.
4. Dla ustalonej gramatyki występuje tylko skończenie wiele różnych zbiorów $C_{p,q}$: każdy jest określony przez swoją część w skończonej kostce $[0,K]^d$.

**Dowód.** Domknięcie w górę wynika z L1. Jeśli $a$ jest minimalny w $C_{p,q}$, to G daje $\pi_K(a)\in C_{p,q}$ i $\pi_K(a)\le a$, więc $a=\pi_K(a)$. Każdy element niepustego zbioru domkniętego w górę dominuje element minimalny. Jeśli istnieje dowolny $c\in C_{p,q}$, to $\pi_K(c)\le K\mathbf1$, zatem $K\mathbf1\in C_{p,q}$. Dalsze dodawanie daje ortant i punkt $c+K\mathbf1$ w każdym wskazanym bloku. W kostce do $M$ ortant zawiera $(M-K+1)^d$ punktów. Ostatni wniosek wynika wprost z G. ∎

**G2 — PROVED (najmniejszy rozmiar bloku dla jednej pary).** Przy $C_{p,q}\ne\varnothing$ najmniejsza liczba całkowita $k$ taka, że każdy blok $c+\{0,\ldots,k\}^d$ spotyka $C_{p,q}$, wynosi

$$k_{p,q}=\min\{n:n\mathbf1\in C_{p,q}\}=\min_{a\in A_{p,q}}\|a\|_\infty\le K.$$

**Dowód.** Trafienie w blok przy $c=0$ wymusza $k\mathbf1\in C_{p,q}$ przez domknięcie w górę. Odwrotnie, ten warunek zapewnia trafienie $c+k\mathbf1$ w każdym bloku. Równość z minimum po bazie wynika z jej reprezentacji ortantowej. Gdy $k=0$, cały zbiór kontekstów jest równy $\mathbb N^d$. ∎

**G3 — PROVED (wspólna półprosta).** Dla ustalonych $p,q,c_0,v\in\mathbb N^d$ zbiór $\{n:c_0+nv\in C_{p,q}\}$ jest pusty albo ogonem. Jeśli jest niepusty, zawiera wszystkie $n\ge K$, dla $K$ z G. Istotnie, po pierwszym trafieniu działa domknięcie w górę. Ponadto $\pi_K(c_0+nv)$ jest stałe dla $n\ge K$: współrzędna z $v_i>0$ osiągnęła $K$, a pozostałe są stałe od początku. To nie twierdzi, że każda półprosta trafia w niepusty $C_{p,q}$.

**Wcześniejszy wynik, nie nowość tej noty.** Dla różnych przyrostów $I=\{n:p+nu\approx q+nv\}$ już dwa trafienia $i<j$ propagują każde trafienie $k\ge i$ o $j-i$. Kolejne odstępy są nierosnące i ostatecznie stałe. [Pełny dowód P5 i reguły trzech indeksów](profile-ograniczonych-celow.md). Dwa trafienia na tej konkretnej półprostej są innym założeniem niż niepustość zbioru wszystkich wspólnych kontekstów. Nie zastępujemy tego wcześniejszego wyniku słabszym wnioskiem z semiliniowości.

## 4. Kontrkontrole i odrzucone rozszerzenia

**PROVED (kontrprzykład do globalnie ograniczonych dziur w $B$ i $B_p$).** W gramatyce $A\xrightarrow a0$ mamy $mA\approx nA\iff m=n$: identyczne stany kopiują ruchy, a różne liczności rozróżnia ciąg odczytów $a$ z większej strony. Nie ma ruchów cichych, więc dotyczy to S i L. Stąd $B$ jest przekątną $\mathbb N^2$, $B_{mA}=\{mA\}$, a odległość $(0,2r)$ od $B$ w normie maksimum wynosi $r$. Gęstość $B$ w kostkach wynosi $1/(M+1)\to0$. Dla par różnych liczności $C_{p,q}$ jest pusty: hipoteza niepustości w G1 jest konieczna. Przekątna nie jest kontrprzykładem do gęstości względem jej własnej otoczki wypukłej; takiej tezy tutaj nie rozstrzygamy.

**PROVED (brak trafień na niektórych półprostych mimo gęstości kostkowej 1).** Dla reguł $A\xrightarrow a0$, $T\xrightarrow aT$ mamy $C_{A,0}=\{xA+tT:t\ge1\}$. Wszystkie konfiguracje z $T$ tworzą jedną silną klasę bisymilarności: zawsze mają ruch $a$, a każdy jego wynik nadal zawiera $T$. Bez $T$ różnicę jednego $A$ rozróżniają odczyty. Zatem każdy blok boku 1 spotyka $C_{A,0}$, ale półprosta $nA$ nigdy go nie spotyka. Dopuszczone jest odejście od półprostej w innym kierunku. To zwykła BPP, nie przykład z założeniem normowania.

**PROVED (kontrola zależności stałej).** Dla kongruencji $x\ E_M\ y\iff(x=y\ \lor\ x,y\ge M)$ na $\mathbb N$, gdzie $M\ge1$, obcięcie z G wymaga $K\ge M$. Przy $p=0,q=1,c=M$ relacja zachodzi, a po obcięciu do $K<M$ nie zachodzi. $K=M$ wystarcza. Przykład wyklucza stałą uniwersalną dla **wszystkich kongruencji**, nawet w wymiarze 1. Nie podajemy realizacji tych kongruencji przez BPP, więc nie wyprowadzamy stąd osobnej dolnej granicy po wszystkich gramatykach.

**Granica wcześniejszego podejścia — zapis metodologiczny / OPEN.** W [stożkach](../proof_attempts/stozki.tex) górna gęstość 1 zbiorów wysokich nierównoważnych wycisków nie daje ograniczenia przerw między dobrymi pasami. Podany tam model kongruencyjnych aproksymantów ma długie przerwy i dolną gęstość 0, ale jest **spoza BPP**. Nie jest kontrprzykładem BPP. G dotyczy jednej relacji końcowej $B$, nie zmiennych progów aproksymacji ani zbiorów $\mathcal E_C$, i nie zamyka tej luki. Nie ponawiamy utożsamienia górnej gęstości z ograniczonymi dziurami ani przenoszenia kontrmodelu do BPP. [Wcześniejsza baza kontekstów nierównoważnych, przed H8](../hypotheses/hipotezy-rang.tex) jest dopełnieniem naszego $C_{X,\beta}$; nowością jest wspólne obcięcie dla **wszystkich** par.

## 5. Efektywność, zależności i przekazanie do redakcji

**PROVED (efektywność względna).** Jeśli podano poprawną formułę PA pełnej relacji $B$, można obliczyć dopuszczalne $K$ z G. Dla każdego $i$ wyliczamy $n=0,1,\ldots$ i rozstrzygamy w PA zdanie $\forall p,q\,[E_n^i(p,q)\leftrightarrow E_{n+1}^i(p,q)]$. Pierwsza równość zapewnia całą dalszą stabilizację, ponieważ $E_{n+1}^i(p,q)=E_n^i(p+e_i,q+e_i)$. L2 gwarantuje zakończenie. Maksimum znalezionych indeksów działa w G. Następnie dla zadanych $p,q$ testujemy skończoną kostkę i wybieramy jej minimalne trafienia, uzyskując dokładną bazę $C_{p,q}$.

Dla samego wspólnego ortantu można również wyliczać $k$ i sprawdzać zdanie PA

$$\Phi(k)=\forall p,q,c\;\bigl(B(p+c,q+c)\Rightarrow B(p+k\mathbf1,q+k\mathbf1)\bigr).$$

G gwarantuje istnienie takiego $k$. Najmniejsza stała ortantowa nie musi być najmniejszą stałą pełnego obcięcia. [K1](../literature/podstawy.md) zapewnia istnienie PA-opisu dla ustalonej gramatyki, nie jednolitą syntezę tego opisu. W pierwotnej iteracji nie rozstrzygnięto obliczalności stałych z samej gramatyki. Poniższe uzupełnienie rozstrzyga negatywnie problem pełnego obcięcia, z jawną zależnością od K16.

**Zależności i zakres kontroli pierwotnych §1–5.** Kongruencja L1 + porządek sumalex + Dickson → ACC L2 → stabilizacja osobno dla każdego $e_i$ → G → G1–G3. PA jest potrzebna dopiero do podanej procedury względnej. Sprawdzono obie strony gry w L1, ścisłość inkluzji w L2, globalne kwantyfikatory baz w G, puste włókna, $K=0$, zerowe współrzędne kierunku i różnicę między odległością w przestrzeni kontekstów a trafieniem na zadanej półprostej. Dowody §1–5 nie zależą od eksperymentów, K16, K21 ani efektywnych twierdzeń dla branching. G promowano później jako K25; §6 używa już osobno K16.

## 6. Nieobliczalność pełnego progu z gramatyki

**Definicje.** $K_{\rm cut}(G)$ oznacza najmniejszą stałą spełniającą G, a $h_{\rm box}(G)$ najmniejszą stałą spełniającą $\Phi$ z §5. Obie istnieją. Pierwsza pozwala obcinać każdy wspólny kontekst bez dodawania nowych typów; druga pozwala dołożyć po $h_{\rm box}$ kopii **wszystkich** typów, gdy jakikolwiek kontekst działa. Zachodzi $h_{\rm box}(G)\le K_{\rm cut}(G)$, nie zakładamy równości. „Obliczalność z gramatyki” oznacza jedną procedurę kończącą się dla każdego wejścia z rozważanej klasy. Nie pytamy, czy pojedynczą ustaloną liczbę można wpisać do programu jako stałą.

**G4 — PROVED, konsekwencja K16.** Nie istnieje jednolita obliczalna funkcja $f(G)$ ograniczająca z góry $K_{\rm cut}(G)$ dla wszystkich skończonych BPP. Nie istnieje nawet na dwuwarstwowej rodzinie H10 z kompilacji K16, mimo rozstrzygalnej bisymilarności pojedynczych par w tej podklasie. To nowy wniosek z wyniku badawczego projektu, nie twierdzenie przypisywane literaturze.

**Dowód.** [Kompilacja K16, §1–2](../examples/gramatyka-diagonalna-006.md) obliczalnie przypisuje programowi $P$ gramatykę $G_P$ i typy $A,Q,X$ takie, że

$$\{n:A+Q+nX\approx Q+nX\}=
\begin{cases}
\varnothing,&P\text{ nie zatrzymuje się},\\
\{H+2,H+3,\ldots\},&P\text{ zatrzymuje się po }H\text{ instrukcjach}.
\end{cases}$$

Niech $K$ będzie dowolnym poprawnym progiem pełnego obcięcia dla $G_P$. Jeżeli program kończy po $H$ instrukcjach, zastosujmy G do baz $A+Q,Q$ oraz kontekstu $(H+2)X$. Dostajemy bisymilarność także przy indeksie $\min(H+2,K)$. Pierwszym poprawnym indeksem jest $H+2$, więc koniecznie $K\ge H+2$.

Gdyby obliczalne $f$ zawsze majorowało najmniejszy próg, każdy zatrzymujący się $P$ kończyłby przed upływem $f(G_P)$ instrukcji. Obliczamy $G_P$, następnie $f(G_P)$ i symulujemy $P$ przez tyle instrukcji, sprawdzając również stan początkowy. Brak zatrzymania w tym czasie dowodziłby niekończenia. To rozstrzygałoby problem stopu, sprzeczność. Argument nie wymaga obliczania samej bisymilarności, K21 ani jakiejkolwiek oceny czasu kompilacji poza jej obliczalnością. ∎

**PROVED — drugi sposób sprawdzenia redukcji.** Z pełnego obcięcia i kongruencji wynika

$$\exists n\;(p+nX\approx q+nX)\quad\Longleftrightarrow\quad p+KX\approx q+KX.$$

Przy świadku $n$ obcinamy do $\min(n,K)$ i ewentualnie dodajemy brakujące kopie $X$; odwrotna implikacja ma świadka $K$. Każdy większy próg działa tak samo. W H10 prawą stronę można rozstrzygnąć, więc obliczalny próg rozstrzygałby nierozstrzygalny problem osi K16. Do punktowej decyzji wystarcza równoległa dodatnia półdecyzja K1 i wyszukiwanie skończonego poziomu odrzucenia przy skończonych zbiorach odpowiedzi. Nie potrzeba oszacowania ACKERMANN. [Pełna decyzja punktowa](granica-ackermanna-006.md)

**PROVED — granice wniosku.** Tak samo wykluczona jest całkowita obliczalna granica pierwszego trafienia zależna od $(G,p,q,X)$, wymagana tylko wtedy, gdy trafienie istnieje: zastosowalibyśmy ją do zakodowanej osi. Nie wykluczamy procedury częściowej kończącej się wyłącznie dla niepustej osi. Nie wyprowadzamy też nieobliczalności $h_{\rm box}$ z nierówności $h_{\rm box}\le K_{\rm cut}$.

### Stała blokowa może pozostać równa jeden

**G5 — PROVED, zakres: oryginalna rodzina gramatyk K16.** Dla każdej gramatyki z [tabeli K16](../proof_attempts/maszyny-resetujace-006.md), w tym każdego $G_P$ powyżej, zachodzi $h_{\rm box}(G_P)=1$. Nie twierdzimy tego o późniejszych rozszerzeniach K16. Pełny próg i próg blokowy są więc zasadniczo różnymi danymi.

**Dowód.** Piszmy $\operatorname{up}(p)$ na wektor liczności wszystkich typów poza dolnym $A$. Prywatna akcja $b_Y$ zużywa jedną kopię górnego typu $Y$, a żaden krok cichy nie tworzy górnego typu. Dlatego maksymalna długość słabego śladu $b_Y^*$ z $p$ wynosi dokładnie $p(Y)$. Różnicy na górnej współrzędnej nie usunie żaden wspólny kontekst. Stąd $C_{p,q}\ne\varnothing$ wymaga $\operatorname{up}(p)=\operatorname{up}(q)$.

Sprawdźmy teraz, dla dowolnej górnej konfiguracji $s$ i $l\ge0$, implikację

$$l+s(P_*)>0\quad\Longrightarrow\quad s+(l+1)A\approx s+lA,$$

gdzie $P_*$ jest typem nazwanym $P$ w tabeli K16, nie programem z G4. Rozszerzamy obronę z §4 K16 na wszystkie takie $s$, nie zakładając pojedynczego sterowania. Do relacji dołączamy pary identyczne i odwrotności. Po prawym silnym ataku lewa strona cicho usuwa dodatkowe $A$ i kopiuje atak, uzyskując identyczność. Po lewym skasowaniu $A$ wystarcza postój. Na lewy bazowy ruch górny $U\to w$ przy obecnym strażniku $Y\in Z$ odpowiadamy regułą $Y\to Y+w$, następnie cicho przepisujemy zachowane $U$ na $A$, również wyrównując strony. W każdym górnym wierszu tabeli $U\notin Z$, więc źródło bazowe pozostaje dostępne po odpowiedzi strażnikowej. Na lewy bazowy $A\xrightarrow hP_*$ przy obecnym strażniku samo $Y\to Y+P_*$ daje identyczność. Pozostałe górne ruchy kopiujemy. Jeśli przy bazowym $h$ strażnika nie ma, to $s(P_*)=0$, a założenie wymusza $l>0$, więc można skopiować również ten ruch.

W każdej rundzie niezakończonej identycznością wielkość $I=l+s(P_*)$ nie maleje. Kopiowane $A\to P_*$ i $P_*\to A$ zachowują $I$, prywatne lub ciche $Y\to A$ dla $Y\ne P_*$ zwiększają ją, a inne niewyrównujące ruchy nie zmniejszają żadnego jej składnika. Jedyna sytuacja bez wskazanej odpowiedzi wymagałaby $I=0$. Relacja jest więc słabą bisymulacją w konwencji S; składanie dopasowań daje także L. Przez przechodniość $s+aA\approx s+bA$ dla wszystkich $a,b\ge1$.

Otrzymujemy dokładnie

$$C_{p,q}\ne\varnothing\quad\Longleftrightarrow\quad
\operatorname{up}(p)=\operatorname{up}(q)\quad\Longleftrightarrow\quad p+A\approx q+A.$$

Dodanie pozostałych typów zapewnia $p+\mathbf1\approx q+\mathbf1$, więc $h_{\rm box}\le1$. Ponieważ $A\not\approx0$ (widoczny atak $h$), lecz $2A\approx A$, istnieje niepuste $C_{A,0}$ niezawierające zera. Zatem $h_{\rm box}\ne0$. ∎

**Nieudana próba — zapis metodologiczny.** Próba przeniesienia dolnej granicy z osi $nX$ na bloki przez samą niepustość $C_{A+Q,Q}$ zawodzi: wspólny kontekst $A$ zawsze działa, także gdy żaden $nX$ nie działa. Zbiory o blokowym progu 1 mogą więc mieć na wybranej osi bardzo długi pusty początek albo całą pustą oś. To sprawdzona przeszkoda dla tej redukcji, nie dowód niemożliwości każdej innej redukcji.

**OPEN — same dziury.** Nie rozstrzygnięto, czy istnieje całkowita procedura zwracająca z dowolnej skończonej gramatyki jakikolwiek dopuszczalny próg blokowy $h(G)\ge h_{\rm box}(G)$. Nie rozstrzygnięto też obliczalności najmniejszego progu. Przy podanej poprawnej formule PA pełnej relacji oba problemy rozwiązuje §5.

## 7. Jakiego dodatkowego wyniku potrzeba do decyzji?

**PROVED — warunkowe kryterium odpowiedzi.** Rozważmy klasę skończonych BPP, dla której podano jedną całkowitą obliczalną funkcję $F(G,p,q,s,a,u)$. Jej argumenty opisują parę, stronę $s$, etykietę $a$ i cel $u$ legalnego silnego ataku. Załóżmy, że z każdej pary bisymilarnej po każdym takim ataku istnieje legalna słaba odpowiedź do $v$ spełniająca $|v|\le F(G,p,q,s,a,u)$ i pozostawiająca parę bisymilarną. Wtedy słaba bisymilarność w tej klasie jest jednolicie rozstrzygalna.

**Dowód.** Ograniczmy Duplikatora do celów mieszczących się w obliczonym pudle, z dokładnym testem legalności słabego ruchu z K1. Skończenie wiele silnych ataków z ustalonej konfiguracji i skończenie wiele dopuszczonych odpowiedzi daje efektywnie skończenie rozgałęzioną grę. Założenie zapewnia wygrywającą obronę wszystkich par bisymilarnych. Z pary nierównoważnej ograniczenie odpowiedzi nie pomaga Duplikatorowi. W grze z ograniczonymi odpowiedziami każda wygrywająca strategia Spoilera ma skończone drzewo, przez lemat Königa; można je odnaleźć przez przegląd kolejnych skończonych głębokości. Otrzymujemy półdecyzję nierównoważności. Równolegle działa niezależna dodatnia półdecyzja K1. Dokładnie jedna kończy się. Sprawdzane są ataki obu stron, a odpowiedzi nadal są zwykłymi słabymi ruchami. ∎

**PROVED — dlaczego K25 nie daje tego kryterium.** K25 zachowuje wartość relacji po odjęciu wspólnego kontekstu z **obu** konfiguracji; nie zachowuje legalności odpowiedzi z ustalonego źródła ani nie pozostawia celu ataku bez zmiany. W gramatyce $A\xrightarrow a0$ relacja jest równością i wystarcza $K_{\rm cut}=0$. Po ataku $(n+1)A\xrightarrow a nA$, przy $n\ge1$, ze źródła odpowiedzi $(n+1)A$ jedynym słabym celem o tej etykiecie jest $nA$. Odjęcie wspólnego $nA$ daje równą parę $(0,0)$, lecz $0$ nie jest legalną odpowiedzią z tego źródła. Ta sama gramatyka ma nieskończenie wiele klas bisymilarności mimo progu zero. Samo skończone pudło kontekstów nie jest skończonym ilorazem gry.

**Związek z literaturą — PROVED, zakres normowanych BPP.** Czerwiński, Hofman i Lasota rozdzielają istnienie liniowego ograniczenia rozmiaru odpowiedzi od efektywnego wyznaczenia jego współczynnika. Ich twierdzenie 8 daje istnienie dla słabej bisymilarności, ale samo nie daje decyzji; dla bisymilarności rozgałęziającej dodatkowa efektywność prowadzi do algorytmu. Nie przenosimy tego drugiego wyniku na słabą bisymilarność. [Artykuł, tw. 6–8 i §3.2, publikacja 2013/2014](https://link.springer.com/article/10.1007/s00224-013-9505-9)

**Zależności i granica wniosków.** K23 daje istnienie PA-strategii i dodatnią półsyntezę, nie efektywny pełny opis regionu zwycięskiego. K25 daje strukturę kontekstów, nie funkcję $F$. W aktualnym stanie projektu [K21](../proof_attempts/dwa-wybory-i-odliczanie.md) ma status **PROVED** i wyklucza jednolitą decyzję dla całej klasy; jako konsekwencja tego wyniku wykluczona jest też funkcja $F$ spełniająca powyższe założenia dla wszystkich BPP. Nie wykonano tu nowego kompletnego audytu redukcji K21; wniosek o pełnym progu G4 zależy wyłącznie od K16. Nowe twierdzenia mogą wspierać algorytmy na wybranych podklasach, ale nie są dowodem rozstrzygalności ogólnej.
