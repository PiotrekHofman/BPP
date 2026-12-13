# Kiedy skończony horyzont rozpoznaje klasę jednej konfiguracji?

**Cel.** W zwykłej BPP ustalamy skończony cel ataku $p$. Pytamy, czy jedna liczba rund wystarcza do odróżnienia go od każdej konfiguracji spoza jego klasy $E=R^{\rm L}_\omega$. W grze L obie strony używają rzeczywistych słabych ruchów. Niech $D^0(p)$ oznacza zbiór konfiguracji osiągalnych z $p$ cicho, o tej samej normie słabej co $p$. Norma $\nu$ liczy najmniejszą liczbę kroków widocznych do stanu bez dostępnej słabej akcji widocznej. Jest nieskończona przy braku takiego wykonania.

## Kryterium lokalne

**PROVED.** Jeśli $K=\nu(p)<\infty$, następujące warunki są równoważne.

1. Istnieje $h$ takie, że dla każdego skończonego $q$ zachodzi $p\,R_h^{\rm L}\,q\Rightarrow p\,E\,q$.
2. Istnieje $k$ takie, że dla każdego $r\in D^0(p)$ zachodzi $p\,R_k^{\rm L}\,r\Rightarrow p\,E\,r$.

W szczególności warunek 1 zachodzi, jeżeli $D^0(p)$ zawiera skończenie wiele klas $E$. W tym przypadku wybieramy z każdej innej klasy poziom odróżniający jej reprezentanta od $p$ i bierzemy maksimum, także z zerem. Liczby klas ani ich reprezentantów nie trzeba znać, żeby znaleźć $h$ pod tym założeniem. Dla każdego $h=0,1,\ldots$ stosujemy test K20, czy rodzina PA $\{(p,q):p\,R_h^{\rm L}\,q\}$ jest zawarta w $E$. Pierwsza odpowiedź dodatnia daje najmniejsze $h$ i formułę klasy wśród wszystkich skończonych konfiguracji $E[p]$. Na wszystkich parach $(p,q)$ odrzuconych w tym horyzoncie jedna strategia PA w L gra według pierwszego odrzucającego poziomu w skończonym zakresie. [Test zawierania dla rodziny](decyzja-pierwszego-poziomu-granicznego.md)

**Dowód kryterium.** Implikacja od 1 do 2 jest ograniczeniem dziedziny. Załóżmy 2 i zaprzeczmy 1. Dla dowolnie dużych $i$ istnieje $q_i$ z $q_i\,R_i^{\rm L}\,p$, lecz poza $E[p]$. Norma o zadanej skończonej wartości $K$ jest rozpoznawalna na skończonym poziomie, wystarczy $K+2$. Dla testu $\nu\le K$ dopuszczamy cichy krok do stanu bez słabej akcji widocznej lub słowo złożone z od jednej do $K$ widocznych akcji do takiego stanu. Wykonalność każdego z tych testów jest zachowana przez odpowiedni skończony poziom L. Przy $K>0$ odrzucamy też $\nu\le K-1$. Zatem na ogonie wszystkie $q_i$ mają normę $K$.

Przechodzimy do nieskończonego podciągu niemalejącego po współrzędnych, zachowując pierwotne indeksy. Taki podciąg istnieje przez kolejne wybieranie podciągu niemalejącego w każdej z skończenie wielu współrzędnych. Norma jest addytywna przez podział przebiegu według pochodzenia tokenów. Dla $i<j$ różnica $q_j-q_i$ ma więc normę zero. Z $q_j$ można cicho przejść do $q_i+d_{ij}$, gdzie $d_{ij}\approx 0$. Martwa reszta jest dopuszczalna także w gramatyce, w której nie każdy token może zniknąć. [Addytywność normy i klasa zera](../examples/wybor-bitu-lts-pa.md)

Ustalmy jeden indeks $i\ge\max(k,K+2)$ na tym podciągu. Dla każdego późniejszego $j$ z $q_j\,R_j^{\rm L}\,p$ otrzymujemy rzeczywistą odpowiedź $p\Rightarrow_\tau r_j$ z $r_j\,R_{j-1}^{\rm L}\,q_i$. Użyliśmy $q_i+d_{ij}\approx q_i$ i przechodniości skończonych aproksymant L. Ponieważ $j-1\ge i$, mamy $r_j\,R_i^{\rm L}\,p$, a zatem $\nu(r_j)=K$. Warunek 2 daje $r_j\,E\,p$. Wobec tego $q_i\,R_{j-1}^{\rm L}\,p$ dla dowolnie dużych $j$, sprzecznie z wyborem tego jednego $q_i$.

Hofman i Totzke wykorzystują porównywalne odpowiedzi o wspólnej normie i skończoną liczbę klas normozachowujących pochodnych w dowodzie zbieżności dla gramatyk z czystymi generatorami. Tutaj warunek 2 dotyczy jednej klasy i jest konieczny oraz wystarczający dla jednolitego horyzontu przy wszystkich przeciwnikach w danej gramatyce. [Hofman i Totzke, lemat 4.3 i twierdzenie 4.4](https://arxiv.org/pdf/1208.2751#page=8)

## Wymuszona postać przeszkody

**PROVED.** Dla $p$ skończonej normy warunek 1 zawodzi dokładnie wtedy, gdy istnieją $b,v\in\mathbb N^d$, $v\ne0$, takie że dla $s_n=b+nv$ zachodzą jednocześnie

* $p\Rightarrow_\tau s_n$, $\nu(s_n)=K$ i $s_n\not\mathrel E p$ dla każdego $n\ge0$,
* dla każdego skończonego $h$ istnieje $N_h$, od którego wszystkie $s_n\,R_h^{\rm L}\,p$,
* wyrazy $s_n$ należą do parami różnych klas $E$.

Istotnie, przy zaprzeczeniu warunku 2 rodzina $D^0(p)\setminus E[p]$ zawiera konfiguracje pasujące do $p$ na dowolnie duże skończone głębokości. Dla ustalonej gramatyki rodzina ma opis PA. Cicha osiągalność jest efektywnie PA, skończona norma jest sumą norm typów, a istnienie formuły $E$ wynika z K20. Z lematu K20 o półprostej stosowanego do par o stałej stronie $p$ dostajemy dwa pierwsze punkty. Jeśli $s_i\,E\,s_j$ dla $i<j$, kongruencja daje $s_i\,E\,s_{i+t(j-i)}$ dla każdego $t$. Na każdym ustalonym poziomie dostatecznie późny wyraz pasuje do $p$. Przechodniość na tym poziomie daje $s_i\,E\,p$, sprzeczność. W drugą stronę pierwsze dwa punkty obalają warunek 1. Istnienie opisu PA tu nie daje procedury wydawania takiego promienia z każdej gramatyki bez wcześniejszej znajomości formuły $E$.

**PROVED — konsekwencja dla jednej pary.** Jeśli para pozostaje w $E$, ale pewien rzeczywisty atak do $p$ nie ma żadnej rzeczywistej odpowiedzi do $E[p]$, to warunek 1 zawodzi dla tego właśnie celu. Przy warunku 1 przynależność pary do $R_{h+1}^{\rm L}$ dostarczyłaby odpowiedzi. Jeśli $p$ ma skończoną normę, powyższy promień znajduje się zatem w jego **własnych** cichych pochodnych. W szczególności w podsystemie domkniętym na kroki, w którym każda konfiguracja ma skończoną normę i spełnia warunek 2, $E$ jest bisymulacją. Z każdej nierównoważnej pary w takim podsystemie istnieje strategia PA w L i w S przez K20. Dla dwóch podsystemów wystarczy założenie o stanach osiągalnych z obu początków, a dowód stosujemy na przekroju i jego odwrotności.

**PROVED — oględziny kandydata z jednego korzenia.** Gdy $p_0\,E\,q_0$, ale $p_0\not\approx q_0$, pewna para osiągalna szeregiem dopasowanych ruchów w $E$ przyznaje atak opisany w poprzednim akapicie. W przeciwnym razie wszystkie pary osiągalne takimi szeregami, wraz z odwrotnościami, tworzyłyby bisymulację zawierającą korzeń. W normowalnym podsystemie także kandydat na brak strategii PA musi więc rzeczywiście umożliwiać dotarcie do celu z powyższym promieniem, gdyż niepowodzenie na skończonym poziomie już daje strategię PA.

## Zamiana promienia na rodzinę odpowiedzi zwykłej gramatyki

**PROVED.** Przy danych $p,b,v$ spełniających powyższe trzy punkty dodajmy świeże typy $I,J$, świeże widoczne $z$ i jedyne nowe reguły

\[
 I\xrightarrow\tau J,\qquad I\xrightarrow z p,\qquad
 J\xrightarrow\tau J+v,\qquad J\xrightarrow z b .
\]

W L para $(I,J)$ należy do $R^{\rm L}_\omega\setminus R^{\rm L}_{\omega+1}$. Po bezpośrednim ataku do $p$ zbiorem odpowiedzi jest dokładnie $T=\bigcup_n\{u:s_n\Rightarrow_\tau u\}$, bo ciche kroki wyemitowanych składników można odroczyć za $z$. Żadne $u\in T$ nie jest w $E[p]$. Istotnie, z $p\Rightarrow_\tau s_n\Rightarrow_\tau u\,E\,p$ wynikałoby $p\,E\,s_n$. Każdy słaby ruch z $s_n$ może skopiować $p$, a ruch z $p$ można do każdej ustalonej głębokości dopasować z $u$ po cichym prefiksie z $s_n$. Z drugiej strony każdy skończony poziom pary $(I,J)$ przeżyjemy. Ruch z $J$ kopiuje $I$ po przejściu do $J$. Ruch z $I$ zaczynający się przejściem do $J$ ma identyczną odpowiedź. Na postój stosujemy indukcję. Na $I\xrightarrow z p\Rightarrow_\tau p'$ wybieramy $s_n\,R_{h+1}^{\rm L}\,p$, a następnie z $s_n$ dopasowujemy sufiks do głębokości $h$. To daje odpowiedź w jednej rundzie. [Reguła wyboru indeksu](../examples/generatory.tex)

**PROVED — dokładne pytanie o strategię.** W S z $(I,J)$ istnieje wygrywająca strategia pozycyjna PA dokładnie wtedy, gdy *jedna* taka strategia starej gry wygrywa ze wszystkich $(p,u)$, $u\in T$. Jedyny silny atak początkowy bez natychmiastowej możliwości wyrównania przez Duplikatora to lewy $I\xrightarrow z p$. Po nim nowe typy już się nie pojawiają. W L równoważny warunek brzmi: istnieje jeden $p'\in D_\tau(p)$ i jedna strategia PA wygrywająca ze wszystkich $(p',u)$, $u\in T$. Spoiler może dołączyć cichy sufiks do ataku otwierającego. Każdy inny atak ma odpowiedź identyczną albo jest lewym postojem, na który Duplikator może pozostać w korzeniu bez końca przeciw strategii pozycyjnej. W obu wariantach wystarczy rozszerzyć strategię podgier jednym przepisem na nowy korzeń, a w przeciwnym kierunku ograniczyć strategię korzenia do starych konfiguracji. Każda pojedyncza para $(p,u)$ ma własną strategię PA przez K20. **OPEN.** Czy można wykluczyć ich jednolity wybór jedną strategią w zwykłej BPP?

## Sprawdzenie założeń

**DISPROVED.** Usunięcie skończonej normy z kryterium lokalnego jest błędne. Dla $U\xrightarrow a U$, $C\xrightarrow a0$, bez reguł cichych, mamy $D^0(U)=\{U\}$. Każde $nC$ przeżywa przeciw $U$ dokładnie $n$ rund i ma inną klasę. Skończoność $D^0$ tylko po jednej stronie wszystkich przyszłych pozycji także nie zapewnia $E={\approx}$. W gramatyce K6 osiągalne z $Y$ stany $Y+nC$ mają po jednej klasie cichych pochodnych, a $nC$ ma ich skończenie wiele. Mimo to $Y\,E\,H+Y$ i $Y\not\approx H+Y$. Atak przełamujący $E$ dochodzi do $H$ z przeciwnej strony. Własne ciche pochodne $H$ zawierają właśnie $nC$ z drugiej części twierdzenia. W tej gramatyce Spoiler wygrywa jedną strategią PA również po wszystkich tych odpowiedziach. [Reguły i strategia K6](decyzja-pierwszego-poziomu-granicznego.md)
