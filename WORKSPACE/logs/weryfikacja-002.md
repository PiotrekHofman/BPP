# Iteracja 002 · Ranga na wielokrotnościach

**Cel.** Odpowiedzieć, czy regularność funkcji Presburgera na jednej półprostej może dać dolne ograniczenie dla wszystkich skończonych wymiarów rangi jednej gry. [Pełny argument](../proof_attempts/ranga-na-wielokrotnosciach.md)

| Zadanie | Wynik |
|---|---|
| Badacz półprostych | **PROVED.** W deterministycznej grze na dodatnich liczbach z jedynym przejściem $2t\to3t$ istnieje ranga naturalna, a dla żadnego skończonego $k$ nie istnieje globalna ranga PA do $\mathbb N^k$. |
| Badacz wcześniejszych prób | **PROVED.** Wcześniejszy kontrmodel wykluczał wszystkie wymiary przez nieokresowość wyboru pierwszego ruchu zapewniającego spadek. Jego reguły także są arytmetyczne. [Wcześniejszy kontrmodel](../hypotheses/hipotezy-rang.tex) |
| Badacz strategii | **PROVED.** Na wspólnokontekstowej osi jedna odpowiedź bisymilarna na ustalony silny ruch przenosi się na większe indeksy przez dodanie kontekstu. Istnienie zwycięskiej kontynuacji po ruchu dopuszcza powrót do tej samej pozycji i nie wystarcza do zapewnienia postępu. [Reguły i przykłady obu mechanizmów](../examples/strategie-graniczne.tex), [przykład pętli](../hypotheses/hipotezy-rang.tex) |
| Koordynator | Sprawdzono porządek kwantyfikatorów: najpierw kandydat na rangę i jego wymiar, potem wspólny okres współrzędnych, w końcu wielokrotność przekraczająca próg. Sprawdzono osobno monotoniczność po dodaniu kontekstu przez indukcję w S i L. |
| Kurator i redaktor intuicji | Zachować kontrmodel arytmetyczny w warsztacie. W syntezie wystarczy wskazać przeszkodę dotyczącą zwykłych BPP przy [pytaniu o H10](../../KNOWLEDGE/06_OPEN_PROBLEMS.md). |
| Redaktor matematyczny | Uwzględniono półprostą zawartą w dziedzinie od pewnego miejsca oraz zagnieżdżenie poziomów przy silnym ruchu z kontekstu. |
| Audytor wiedzy | Przeczytano wszystkie dziesięć dokumentów syntezy. Sprawdzono indukcję dla obu gier, kwantyfikację po kandydacie na rangę i ograniczenie do osi ze wspólnym kontekstem. Nie zgłoszono dalszych poprawek. |

**OPEN.** Nie uzyskano gramatyki BPP bez globalnej rangi PA w każdym skończonym wymiarze. Bezwarunkowe wymuszanie rosnącego powrotu na osi wspólnego kontekstu jest sprzeczne z własnością kanonicznego poziomu. Ta próba nie rozstrzyga, czy takie ograniczenie można narzucić strategiom opartym na rangach PA.
