# Strategia PA bez skończonego drzewa ataków słownych

**PROVED.** W zwykłej gramatyce BPP z rysunku 2 Hofmana i Totzkego istnieje z jednej pary pozycyjna strategia Presburgerowska wygrywająca w grze L. W każdej rozgrywce strategia zmienia stronę najwyżej trzy razy. Z tej samej pary żadna strategia nie wygrywa w ograniczonej liczbie rund nawet w grze, w której atakiem może być całe słowo. Pierwsze dwa stwierdzenia wynikają z poniższej konstrukcji. Ostatnie jest treścią twierdzenia 5.2 dla tej pary. [Hofman i Totzke, rys. 2 i tw. 5.2](https://arxiv.org/pdf/1208.2751#page=10)

**Definicje.** W jednej rundzie L Spoiler wybiera stronę, etykietę i konkretny cel słabego kroku. Duplikator wybiera dowolny cel słabej odpowiedzi na tę samą etykietę. W rundzie słownej obaj dopasowują całe skończone słowo widoczne, przy czym każdy wybiera cel własnego ruchu. Słowo puste oznacza ruch cichy. Strategia pozycyjna PA jest funkcją aktualnej uporządkowanej pary, której graf wyboru strony, etykiety i celu jest definiowalny w arytmetyce Presburgera.

## Gramatyka i wybór ruchu

Jedyną widoczną literą jest $a$. Wszystkie reguły są następujące.

| Typ | Cele silnego $a$ | Cele silnego $\tau$ |
|---|---|---|
| $X$ | $Z$ | $Y$ |
| $Y$ | $0$ | $Y+L,\ R$ |
| $Z$ | — | $Z+L,\ 0$ |
| $L$ | $R$ | $L+Q,\ 0$ |
| $R$ | $R$ | $0$ |
| $Q$ | $0$ | $0$ |

Stosujemy pierwszy pasujący wiersz. Nazwy $p,q$ oznaczają odpowiednio lewą i prawą konfigurację.

| Warunek | Atak Spoilera |
|---|---|
| $(p,q)=(X,Y)$ | Z lewej $a$ do $Z$. |
| Jedna strona to dokładnie $R$, druga to $v$ złożone wyłącznie z $Z,L,Q$. | Jeśli $v$ ma $Z$ lub $L$, zagraj z $v$ cicho do pojedynczego $Q$. Jeśli $v=jQ$, również dla $j=0$, zagraj $a$ z $R$ do $R$. |
| Jedna strona to dokładnie $Q$, druga to $0$. | Zagraj $a$ z $Q$ do $0$. |
| $p=Z$, a $q$ składa się z $Y,L,R,Q$ i zawiera $Y$ lub $R$. | Z prawej cicho do pojedynczego $R$. Przypadek $q=R$ rozstrzyga wcześniejszy wiersz. |
| $p=Z$ i $q=nL+jQ$, gdzie $n>0$. | Z lewej $a$ do $Z+R$. |
| $p=Z$ i $q=jQ$. | Z lewej $a$ do $Z$. |
| $p=Z+R$, a $q$ składa się z $L,R,Q$. | Z lewej cicho do $Z$, jeśli $q$ zawiera $R$, i do $R$ w przeciwnym razie. |

Wiersze używają tylko testów zera, liczności tokenów i równości z ustalonymi konfiguracjami. Każdy wskazany atak jest legalny. W szczególności $Z$ może cicho wytworzyć $L$ i wykonać $L\xrightarrow a R$, kończąc w $Z+R$. Aby zachować $Z$ przy ruchu $a$, wytwarza $L$, z niego dodatkowe $Q$, wykonuje $Q\xrightarrow a0$ i kasuje $L$. Mając $Z$ lub $L$, można też cicho wytworzyć pojedyncze $Q$ i skasować pozostałe tokeny ze zbioru $Z,L,Q$. W razie potrzeby strategię rozszerzamy na pary poza tabelą pustym lewym krokiem cichym zachowującym lewą konfigurację. Rozszerzenie jest pozycyjne i ma graf PA.

## Zakończenie każdej rozgrywki

Po otwarciu z $X$ dowolna odpowiedź z $Y$ trafia do konfiguracji nad $Y,L,R,Q$. Nie ma tu znaczenia, który token wykonał widoczny krok. Każdy taki **osiągalny** cel albo zawiera $Y$ lub $R$, albo jest postaci $nL+jQ$. Poniżej sprawdzamy obie możliwości dla wszystkich kolejnych odpowiedzi.

* **Redukcja do czystego $R$.** Gdy lewa strona to $Z$ i prawa zawiera $Y$ lub $R$, Spoiler może zostawić po prawej jedno $R$, przepisując w razie potrzeby $Y$ na $R$ i kasując resztę. Każda cicha odpowiedź z $Z$ zawiera wyłącznie $Z,L,Q$. Przy prawym czystym $R$ od razu stosujemy drugi wiersz tabeli. Do identycznej sytuacji z zamienionymi stronami dochodzimy, gdy lewym cichym atakiem zastępujemy $Z+R$ przez $R$, a prawa strona zawiera tylko $L,Q$. Odpowiedź cicha nie może wtedy utworzyć $R$.
* **Czyste $R$ przeciw $v$.** Jeśli $v$ zawiera $Z$ lub $L$, atak cichy do $Q$ pozostawia przeciwnikowi tylko odpowiedzi $R$ i $0$. Z pary $Q,0$ wystarczy jeden atak. Z pary $R,jQ$ Spoiler powtarza $a$ z $R$. Każda odpowiedź zużywa co najmniej jedno $Q$. Ta sama argumentacja kończy od razu przypadek wyjściowy $v=jQ$.
* **Pętla z $Z$.** Z pary $(Z,nL+jQ)$ dla $n>0$ gramy $a$ do $Z+R$. Jeżeli po prawej nie ma teraz $R$, następuje opisana redukcja do czystego $R$ po lewej. Jeżeli po prawej jest $R$, musiało powstać z jednego $L$ podczas jedynego widocznego kroku. Kroki ciche z prawej mogą wytwarzać $Q$, ale nie zwiększają liczby $L$. Po lewym ataku cichym do $Z$ pozostają dwie możliwości. Jeśli prawy $R$ przetrwał, przechodzimy do redukcji po prawej. W przeciwnym razie para znów ma postać $(Z,n'L+j'Q)$, gdzie $n'<n$. Przy $n=0$ każda odpowiedź na lewe $a$ do $Z$ zmniejsza $j$. Domyka to indukcję po $n$, bez żadnego ograniczenia na nową liczbę $j'$.

W części powtarzanej przy spadku $n$ wszystkie ataki są lewe. Po niej możliwe są kolejno prawy atak do $R$, lewy atak do $Q$ i prawe ataki z $R$. Jeśli do czystego $R$ schodzimy po lewej, analogiczna końcówka wymaga najwyżej dwóch zmian strony. Pozostałe przypadki są krótsze. Daje to wspólną granicę trzech zmian strony.

## Dlaczego nie działa kompresja do słów

W tej samej gramatyce $X\approx^W_\omega Y$ oraz $X\not\approx Y$. Pierwsza relacja oznacza, że dla każdego naturalnego $h$ Duplikator potrafi odpowiedzieć przez $h$ rund słownych. Zatem skończone drzewo, w którym pojedyncza krawędź realizuje jedną rundę słowną i którego rozgałęzienia pokrywają wszystkie odpowiedzi, przeczyłoby temu twierdzeniu przy $h$ równym wysokości drzewa. Argument obejmuje symboliczne grupowanie dowolnie wielu odpowiedzi. Skończony opis powyższej strategii zachowuje informację ujawnianą po każdym ruchu. Kontynuacja pętli i wybór jej wyjścia zależą od tego, czy w odpowiedzi pojawił się i pozostał $R$. [Źródło dolnej granicy](https://arxiv.org/pdf/1208.2751#page=10)
