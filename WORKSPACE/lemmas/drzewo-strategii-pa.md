# Kiedy strategia presburgerowska ma skończone drzewo?

**Zakres.** W zwykłej grze słabej bisymulacji skończonych konfiguracji BPP ustalamy pozycyjną strategię Spoilera $\sigma$. Jej opis PA wskazuje stronę, etykietę i cel ataku. W S atak jest silny, w L może być słaby. Duplikator zawsze odpowiada słabo. Badamy wygraną z podanej pary przy zachowaniu tego wyboru ruchów.

## Drzewo, w którym jedna warstwa odpowiada jednej rundzie

**PROVED.** Skończone drzewo symboliczne tego rodzaju, obejmujące wszystkie odpowiedzi, istnieje dla $\sigma,z$ dokładnie wtedy, gdy pewne $h<\omega$ ogranicza z góry liczbę rund potrzebnych $\sigma$ do wygranej z $z$ przeciw każdej obronie. W takim drzewie wolno jedną zmienną lub formułą PA reprezentować wszystkie dopasowania danego ataku. W wysokości liczymy również ostatni atak bez odpowiedzi.

Niech $A_\sigma(z)$ oznacza, że w $z$ strategia wyznacza legalny atak, a $T_\sigma(z,z')$, że Duplikator może nań odpowiedzieć z wynikiem $z'$. Oba predykaty są efektywnie PA przy danej formule strategii, bo silne i słabe kroki BPP mają efektywne opisy PA. Określamy

$$
B_0=\varnothing,\qquad
B_{h+1}=\{z:A_\sigma(z)\ \land\
                 \forall z'\,(T_\sigma(z,z')\Rightarrow z'\in B_h)\}.
$$

Indukcja po $h$ daje dokładnie pozycje wygrywane w co najwyżej $h$ rundach. Sprawdzenie $A_\sigma$ wyklucza zwycięstwo w pozycji, w której Spoiler sam nie może zaatakować. Rozwinięcie formuły $B_h$ jest skończonym drzewem symbolicznym obejmującym każdą odpowiedź. W przeciwnym kierunku wysokość skończonego drzewa ogranicza długość każdej reprezentowanej rozgrywki. W drzewie *konkretnych pozycji* potrzebna jest ponadto skończona liczba różnych następców w każdym osiągalnym węźle. Jeżeli ten ostatni warunek zachodzi i strategia wygrywa, skończoność całego drzewa wynika z lematu Königa. [Hofman i Totzke, lemat 3.6 i twierdzenie 3.7](https://arxiv.org/pdf/1208.2751#page=6)

**DISPROVED — kompresja do takiego drzewa z samej definiowalności strategii.** W gramatyce $C\xrightarrow a0$, $C\xrightarrow{\tau}0$, $H\xrightarrow{\tau}H+C\mid0$, $Y\xrightarrow{\tau}Y+C$, $Y\xrightarrow b0$ zaczynamy z $(H+Y,Y)$. Po lewym $b$ do $H$ możliwe pozycje to dokładnie $(H,iC)$ dla $i\ge0$. W L reguła „powtarzaj lewy $H\Rightarrow_a H$” wygrywa po najwyżej $i+1$ dalszych atakach. Duplikator może odpowiedzieć na dokładnie $i$ ataków, zużywając po jednej kopii. W S Spoiler naprzemiennie produkuje jedną kopię $C$ i zużywa ją przez $a$. Obie strategie są pozycyjne PA i nie zmieniają strony. Także przy swobodnym wyborze ataków początkowa para przeżywa wszystkie skończone poziomy w obu wariantach. Jej ostatni przeżyty poziom to $\omega$. [Dowód dla wszystkich otwarć](rangi.md)

**PROVED — kompresja z parametrem.** W L ten sam przykład ma skończony dowód z dwiema instrukcjami. Po otwarciu podstawiamy liczbę $i$ z odpowiedzi Duplikatora i gramy $a^{i+1}$ z $H$. Każde dopasowane $a$ zmniejsza prawą liczbę tokenów co najmniej o jeden. Indukcja po $i$ uzasadnia rozwinięcie drugiej instrukcji w zwykłe rundy. Przy dopuszczeniu osobnej rundy na dowolne wybrane słowo istnieje ponadto para z jawną strategią PA w L przeżywająca wszystkie skończone poziomy *słowne*. Dla tej pary skończony dowód przez indukcję grupuje ruchy w zależności od odpowiedzi w środku grupy. [Gramatyka Hofmana i Totzkego oraz reguły strategii](drzewo-slowne-ht.md)

## Czy każdy wygrywający wybór ruchów ma efektywnie sprawdzalny skończony dowód?

**PROVED.** Istnieją jedna skończona gramatyka $G$, jedna strategia pozycyjna PA $\sigma$ i rodzina par $z_e=(S+eY,J)$, dla których

$$
\sigma\text{ wygrywa z }z_e
\quad\Longleftrightarrow\quad
\forall i\in\mathbb N\;\;P_e(i)\mathord\downarrow .
$$

Tu $P_e$ oznacza program o kodzie $e$ w ustalonej uniwersalnej numeracji. Na wszystkich rozgrywkach ze wszystkich $z_e$ strategia wybiera tylko silne lewe ataki i czyta wyłącznie lewą konfigurację. Gramatyka może jednocześnie zapewniać wygraną innym ruchem w pierwszej rundzie dla każdego $e$.

**Konstrukcja.** Lewa strona zaczyna od $S\xrightarrow{s}Q_0$, zachowując $e$ kopii typu $Y$. Po prawej są wyłącznie następujące reguły dla świeżych typów $J,U,D$:

$$
J\xrightarrow{\tau}J+D,\qquad J\xrightarrow{s}U,\qquad
U\xrightarrow aU,\qquad D\xrightarrow b0 .
$$

Z $J$ na $s$ można zatem odpowiedzieć dokładnie konfiguracjami $U+nD$, $n\ge0$. Po otwarciu po prawej nie ma kroków cichych. Litera $a$ zachowuje konfigurację, a każde $b$ zużywa dokładnie jedno $D$.

Po lewej implementujemy jeden deterministyczny program licznikowy. Odczytuje z $Y$ kod $e$, zapamiętuje go i wykonuje kolejno $P_e(0),P_e(1),\ldots$. Po ukończeniu każdego obliczenia wykonuje osobną instrukcję emisji $b$ i przechodzi do następnego argumentu. Wszystkie pozostałe mikroinstrukcje mają etykietę $a$. Program obsługujący tę pętlę sam nigdy się nie zatrzymuje. Jeśli któreś $P_e(i)$ się nie kończy, wykonuje już zawsze kolejne kroki jego interpretacji. Stosujemy jeden uniwersalny interpreter o ustalonej skończonej liczbie liczników. [Model obliczeń rejestrowych, Shepherdson i Sturgis](https://www.cs.cmu.edu/~15455/resources/ShepherdsonSturgis1963.pdf)

Każda instrukcja ma znacznik $Q_i$. Inkrementację licznika $X$ realizuje silny krok $Q_i\xrightarrow aQ_j+X$, skok realizuje $Q_i\xrightarrow aQ_j$, a emisję $Q_i\xrightarrow bQ_j$. Dla instrukcji „przy $X=0$ idź do $j$, inaczej zmniejsz $X$ i idź do $k$” dodajemy świeży $T_i$. Gdy $X=0$, strategia wybiera $Q_i\xrightarrow aQ_j$. W przeciwnym wypadku wybiera kolejno $X\xrightarrow aT_i$, $Q_i\xrightarrow a0$ i $T_i\xrightarrow aQ_k$. W kolejnych dwóch stanach obecność $Q_i+T_i$ lub samego znacznika $T_i$ jednoznacznie wskazuje wymagany ruch. Przy czystych znacznikach sterowania strategia testuje jedynie liczności i wybiera jedną z ustalonych reguł. Wszystkie testy są PA. Indukcja po instrukcjach pokazuje, że osiągalne lewe pozycje mają dokładnie wskazane znaczniki. Poza opisanymi pozycjami wybieramy pierwszy legalny silny atak w ustalonym porządku stron i reguł, jeśli taki istnieje. Gdy nie ma silnego ataku, Spoiler w S nie ma ruchu, a w L może wybrać lewy pusty krok cichy. Dodajemy także $S\xrightarrow h0$ z nową widoczną etykietą. Strategia $\sigma$ wybiera w otwarciu $s$. [Wcześniejsza kompilacja z jednokrotną zmianą strony](../proof_attempts/ranga-na-wielokrotnosciach.md)

**Obie implikacje.** Jeśli $P_e$ jest totalny, po każdym wyborze $n$ po skończonym czasie dochodzi do $(n+1)$-szej emisji $b$, na którą odpowiedź jest niemożliwa. Jeśli $j$ jest najmniejszym argumentem, na którym $P_e(j)$ się nie kończy, lewa strona emituje dokładnie $j$ liter $b$. Po wyborze $n=j$ Duplikator może odpowiadać bez końca. Obejmuje to $j=0$. Niezależnie od $e$ swobodny Spoiler może w pierwszej rundzie zaatakować przez $h$, którego $J$ nie dopasuje. Na każdej rozgrywce ze startów $z_e$ ataki wybrane przez $\sigma$ są silne i pozostają legalne również jako ataki L do tych samych celów.

**Wniosek o kwantyfikatorach.** Niech $V(e,c)$ będzie efektywnie sprawdzalnym lub choćby półrozstrzygalnym warunkiem, że skończony napis $c$ poprawnie poświadcza wygraną tej strategii z $z_e$. Gdyby był trafny i zupełny, to $\{e:\exists c\,V(e,c)\}$ byłby rekurencyjnie przeliczalnym zbiorem kodów programów totalnych. Ten zbiór nie jest rekurencyjnie przeliczalny. Dla dowolnej maszyny $M$ skonstruujmy program, który na wejściu $i$ bada pierwsze $i$ kroków $M$ z ustalonego wejścia. Jeśli wykryje zatrzymanie, zapętla się, a w przeciwnym razie kończy. Tak uzyskany program jest totalny dokładnie wtedy, gdy $M$ się nie zatrzymuje. Dowolny trafny $V$ pomija więc co najmniej jeden wygrywający start, który może zależeć od $V$. Wniosek obejmuje skończone drzewa z indukcją, pętlami lub regułami opisującymi wiele rund, o ile ich poprawność podlega takiej efektywnej weryfikacji.

**OPEN.** Czy dla każdej *nierównoważnej pary* istnieje jakaś strategia Spoilera, której wygraną potwierdza świadectwo z jednego wspólnego, efektywnie sprawdzalnego systemu? Taka zupełność dałaby półprocedurę dla nierównoważności, a wraz ze znaną półprocedurą dla bisymilarności algorytm decyzyjny. Powyższa konstrukcja pozwala wszystkim parom $z_e$ mieć ten sam prosty dowód z ruchem $h$. [Półprocedura dla bisymilarności](../../KNOWLEDGE/03_KEY_RESULTS.md)
