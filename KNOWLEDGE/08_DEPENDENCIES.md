# Zależności dowodów

Statusy dotyczą wskazanych twierdzeń. Ich założenia i sformułowania są zebrane w [wyborze wyników](03_KEY_RESULTS.md). Obie gałęzie rozumowania zaczynają się od [reguł gry](01_DEFINITIONS.md).

| Status | Od czego wychodzimy | Co uzyskujemy |
|---|---|---|
| PROVED | K16 dla zmiennego progu, widoczne odliczanie z jednorazowego wyboru $n$ oraz dodatnia półdecyzja K1 | K21, $\Sigma^0_1$-zupełność bisymilarności. Z K20 wynika także górna granica dla $R_{\omega+1}^{\rm L}$. |
| PROVED | K21, sterowany program licznikowy K18 i diagonalizacja z testem K4 | Z jednego startu istnieje strategia PA, a żadna lokalna ranga PA dowolnego skończonego wymiaru nie wystarcza. |
| PROVED | K16 z kolorem ostatniej krawędzi cyklu, osobne przeniesienie licznika, obrona wymuszająca dokładny stan i okresowość jednowymiarowych zbiorów PA | K22, jedna wygrywająca para zwykłej BPP bez wygrywającej strategii pozycyjnej PA w S i L. |
| PROVED | K1, progi obcięcia celów, zwartość domkniętych zbiorów odpowiedzi i semiliniowość kongruencji | K20 rozstrzyga członkostwo pojedynczej pary w $R_\omega^{\rm L}$ oraz istnienie wspólnego horyzontu L dla rodziny PA. Skończone odrzucenie daje strategię PA w S przez rozpisanie ataku gry Parikha. |
| PROVED | Addytywność normy z K9, kongruencja, skończona liczba klas cichych pochodnych po jednej stronie i przejście z gry Parikha do S | Warunek istnienia lokalnej strategii PA dla każdej nierównoważnej pary z daną prawą stroną. W gramatyce dwóch składników wykładniczy czas z K3 i wzrost funkcji PA wykluczają optymalność wszystkich wyborów po otwarciu. |
| PROVED | Efektywny opis słabego ruchu i semiliniowość kongruencji | K1, półdecyzja strony dodatniej. Razem z lokalnymi certyfikatami daje implikację warunkową K4. |
| PROVED | Program licznikowy, wybór skończonego zapasu w jednej słabej odpowiedzi i niepółrozstrzygalność totalności | K18 wyklucza zupełną efektywną weryfikację skończonych świadectw dla zadanej strategii PA. Osobno twierdzenie 5.2 Hofmana i Totzkego wraz z tabelą ruchów oddziela skończony dowód indukcyjny od skończonego horyzontu rund słownych. |
| PROVED | Wielokrotne wybory przyrostu zapasu, kończący się test prefiksu i zupełność dobrego ufundowania drzew | Wzmocnienie K18 przy jednym porównaniu liczników. Drzewo malejących ciągów poniżej $\omega^\omega$ wyklucza wszystkie skończone wymiary dla wskazanej strategii z jednego startu. |
| PROVED | Osiągalność BPP z Parikhiem, obustronne dopasowanie, profil rozdzielający prawe klasy i koszty z K9 | K19 daje efektywną bisymilarność na przekroju, a przy wskazanych obserwacjach także rangę dwuwymiarową. K17 wyklucza taki profil kosztowy dla wszystkich potomków pewnego pojedynczego prawego stanu. |
| PROVED | Definicja aproksymanty, indukcja po randze, ścisły spadek zbiorów nieminimalnych reprezentantów i ograniczenie drzewa w wymiarze $d$ | K2, skończony wymiar abstrakcyjny. Skończenie wiele słabych celów wystarcza do rangi skalarnej, a w K3 osobno używa się ograniczenia wzrostu funkcji PA. |
| PROVED | K1, obserwacja zachowana na poziomie ω, skończenie wiele klas we włóknie odpowiedzi | K5, rozstrzygalność i próg ω·2 w L. Niezależny rachunek dolnej granicy daje ostrość K6. |
| PROVED | K5 oraz rozkład ścieżek cichego sterowania lub pomiar po wyczerpaniu ruchów | K7 i K8, dwa zastosowania do zmian sterowania. Każde ma własne założenia. |
| PROVED | Rzut kroków na potomków pojedynczego tokenu i możliwość zmiany strony ataku | K9, addytywny koszt wyłączenia akcji. Jego zastosowanie do rezerwacji daje K11. K9 wraz z K5 daje test wykorzystany w K10. |
| PROVED | Odjęcie wspólnego kontekstu w S i okresowość jednowymiarowych zbiorów PA | K12, jeden silny pierwszy ruch z ograniczonym przekroczeniem indeksu przy powrocie. |
| PROVED | Niezależne ciche rozwinięcia tokenów i prywatne odczyty dwóch kolorów | K13, dowolny wzorzec reszt dla wybranego otwarcia. Prawy atak do jednej nierozwiniętej kopii daje ograniczenie dla całej gry. |
| PROVED | Kongruencja względem dodawania, a w H10 także rozkład zachowań ograniczonych | Ograniczenia pełnej bisymilarności na prostej pod K13. |
| PROVED | Domknięcie obszaru zakończenia sieci w dół, twierdzenie Zulegera, K1 i atak obniżający poziom z K2 | K14, obliczalny certyfikat na sumie obszarów dla podalfabetów. Przykład 8 wyklucza zupełność rozszerzenia o stałą liczbę ruchów wstępnych w S. |
| PROVED | Reguły sześciotypowej gramatyki, odpowiedź wyrównująca górne liczności, podwojenia zapasu | K15 oblicza dokładny budżet jednej reguły. Inna reguła zapewnia ograniczenie rozważane w K12. |
| PROVED | K15 o powrocie, K1 o słabym kroku, okresowość zbiorów PA na osi i jawny certyfikat dwóch współrzędnych | Klasyfikacja recept otwarcia według obecności postępu arytmetycznego w zbiorze wyjątków. |
| PROVED | Osiągalność stanu maszyny z resetami, rachunek minimalnych poprzedników i jawne reguły z odpowiedzią wyrównującą; osobno świadek z K2 i oszacowanie długości ciągu wektorów | K16 dla pojedynczej pary. Dla półprostej liczbę tokenów uzależniamy od indeksu, a zbiór możliwych indeksów od czasu pracy programu. |
| PROVED | Parametr pokrywalności z K16, niepółrozstrzygalność nieograniczoności sieci resetujących lub niekończenia programu i efektywny test kandydata z K1/K4 | K17, brak jednej rangi PA w jakimkolwiek skończonym wymiarze. Samopodstawienie do programu szukającego certyfikatu wyznacza jedną gramatykę. |

[Pełne dowody i literatura](../WORKSPACE/README.md) · [Kontrola założeń](../WORKSPACE/logs/weryfikacja-001.md)
