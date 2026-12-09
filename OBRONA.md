# Ściąga na obronę – HaskLab (wariant E)

## 1. Decyzje i zakres (przeczytaj najpierw)

- **Wariant E.** Wyliczony oryginalną funkcją `przypiszGrupe` ze specyfikacji dla naszych trzech numerów
  indeksów (kolejność indeksów nie ma znaczenia). Prowadzący sprawdza to przy oddawaniu i na obronie.
- **Cel: zaliczyć projektem, który każdy z nas zna w całości.** Na obronie każdy musi znać cały kod
  i wprowadzić na żywo drobną zmianę. Nieznajomość kodu obniża ocenę indywidualną, w skrajnych
  przypadkach do 0 p.p. Dlatego kodu jest mniej, ale każdą linijkę da się wytłumaczyć.
- **Zrobione:** części 1, 2, 5, 6 oraz z części 4 komenda `binomfact`.
- **Świadomie pominięte:** część 3 (język zapytań ONP), predykaty wariantu (`squarefree`, `sigma2sq`)
  i bonusy z części 7 (testy, zmienne w BST, parser infiksowy).
- **Wynik: 58 pkt ze 100, czyli ok. 8,7 p.p. z 15** (100 pkt = 15 p.p.).
- **Terminy:** oddanie na eNauczaniu do 10.12.2026, 24:00 (spóźnienie obniża ocenę, nawet do 0 p.p.);
  obrony 8–11.12 albo 15–18.12, zapis osobno.

### Punkty – co z czego

| Część | Podpunkt ze specyfikacji | Max | Stan | Liczymy |
|---|---|---:|---|---:|
| 1. Audit | monada `Audit` (Functor, Applicative, Monad) + `tellAudit`, `runAudit`, `evalAudit` | 8 | ✅ | 8 |
| | klasa `Reportable` z instancjami dla `NumberProfile`, `QueryResult` i wyniku wariantu | 4 | ⚠️ 2 z 3, brak `QueryResult` (część 3) | 3 |
| | bloki `do` w `analyzeNumber`, `evalQuery` i komendzie wariantu | 3 | ⚠️ 2 z 3, brak `evalQuery` (część 3) | 2 |
| 2. Engine | `divisors`, `properDivisors`, `aliquotSum`, `NumberClass`, `classifyNumber` | 6 | ✅ | 6 |
| | `primes`, `isPrime`, `primeFactors`, `toDigitsBase`, `isPalindromeBase`, `fibonacci` | 6 | ✅ | 6 |
| | rekord `NumberProfile`, `analyzeNumber` w `do`, instancja `Reportable` | 8 | ✅ | 8 |
| 3. ONP | typy ADT, parser ONP, `compileFilter`, `evalQuery` | 30 | ❌ | 0 |
| 4. Wariant E | predykaty `squarefree` i `sigma2sq` w zapytaniach ONP | 7 | ❌ bez części 3 nie ma ich gdzie użyć | 0 |
| | komenda `binomfact <n> <k>` z Audit i Reportable | 8 | ✅ | 8 |
| 5. REPL | `replLoop :: Bool -> IO ()`, flaga `:trace`, `hFlush`, `isEOF` | 5 | ✅ | 5 |
| | polecenia (zapytania, `analyze`, wariant, `:trace`, `:help`, `:quit`) i błędy `[BLAD]` | 6 | ⚠️ wszystko poza zapytaniami list/count/sum/max | 4 |
| | brak logiki i parsowania w `Main.hs`, wspólne `printAudited` | 4 | ✅ | 4 |
| 6. Jakość | jawne sygnatury, 0 ostrzeżeń `-Wall`, bez `head`/`tail`/`read`/tabulatorów | 3 | ✅ | 3 |
| | `EXAMPLES.txt`: 6 poleceń (analyze, 2 zapytania ONP, błąd, 2 × wariant) | 2 | ⚠️ 6 poleceń, ale zamiast zapytań ONP są `:trace on` i drugie `analyze` | 1 |
| 7. Bonus | testy / zmienne w BST / parser infiksowy | +10 | ❌ | 0 |
| **Razem** | | **100** | | **58** |

Przy ⚠️ liczymy ostrożnie; ostatecznie punkty przyznaje prowadzący.

### Skąd jest kod

| Co | Plik | Skąd |
|---|---|---|
| `divisors`, `properDivisors`, `aliquotSum` | Engine.hs | Instrukcja Laboratoryjna, rozdz. 12.2 |
| `NumberClass`, `classifyNumber` | Engine.hs | Instrukcja 12.3 |
| `toDigitsBase`, `isPalindromeBase` | Engine.hs | Instrukcja 12.5 |
| `isPrime` | Engine.hs | Instrukcja 13.1 |
| `primes` | Engine.hs | Instrukcja 13.2 |
| `primeFactors` | Engine.hs | Instrukcja 13.3, bez nieużywanego `ps@` (pod `-Wall` dawał ostrzeżenie) |
| `fibonacci` | Engine.hs | Instrukcja 8.5 |
| `legendre`, `binomialPrimeExp` | Engine.hs | Instrukcja 14.4 |
| `parseInteger` | Query.hs | Instrukcja 11.5 (ta sama jest w podpowiedziach specyfikacji) |
| monada `Audit` | Audit.hs | nasza, na wzór monady `Log` z Instrukcji 11.4; typ i nazwy funkcji narzuca specyfikacja |
| `Reportable`, `NumberProfile`, `analyzeNumber`, `takNie` | Audit.hs, Engine.hs | nasze; zawartość profilu narzuca specyfikacja |
| `BinomResult`, `binomFactorSum` | Engine.hs | nasze (wariant E) |
| `Command`, `parseCommand`, `parsePositive`, `parseBinomFact`, `helpText` | Query.hs | nasze |
| `main`, `replLoop`, `runCommand`, `printAudited` | Main.hs | nasze; sygnatury `replLoop` i `printAudited` są w specyfikacji |
| prompt `hasklab> `, `[INFO] ...`, logi i wynik `analyze`, `[BLAD] ...` | Main.hs, Engine.hs | skopiowane ze scenariusza w rozdz. 5 specyfikacji |

Specyfikacja (rozdz. 1) pozwala bezpośrednio korzystać z gotowych funkcji z rozdz. 12–15 Instrukcji,
a kontrola antyplagiatowa pomija funkcje wzięte wprost z Instrukcji. Od Instrukcji różnimy się tylko
formatowaniem (wcięcia po 2 spacje) i usuniętym `ps@` w `primeFactors`.

## 2. Decyzje – dlaczego tak

1. **Bez części 3 (30 pkt).** To największa i najtrudniejsza część: 7 nowych typów (w tym rekurencyjny
   `FilterExpr`), stosowy parser ONP, kompilacja drzewa do funkcji (`compileFilter`) i leniwy
   ewaluator z `L.foldl'`. Na obronie każdy musiałby umieć ją zmieniać (np. dodać operator XOR).
   Jej kawałki zależą od siebie (parser bez ewaluatora nic nie daje), więc nie da się jej sensownie
   zrobić w połowie.
2. **Z części 4 tylko `binomfact` (8 z 15 pkt).** W tabeli wariantów predykaty to „2 predykaty w ONP”:
   warunki filtra w zapytaniach typu `list take 5 primes squarefree`. Bez części 3 nie ma zapytań, więc
   nie ma jak ich wywołać. `binomfact <n> <k>` to zwykła komenda REPL, jak `analyze`, więc działa sama.
3. **Funkcje liczbowe z Instrukcji, nie własne.** Specyfikacja na to pozwala i mówi wprost, że sednem
   projektu jest architektura, a nie optymalizacja algorytmów. Na obronie nie trzeba wyprowadzać
   algorytmów, tylko rozumieć kod.
4. **Własna monada `Audit`.** Wymaga jej specyfikacja (`data Audit a = Audit [String] a`), a gotowa
   monada `Writer` jest w pakiecie `mtl`, spoza `base`, więc i tak byłaby zakazana. Wzór to monada `Log`
   z Instrukcji 11.4. Różnica: zamiast jednego `String` mamy listę wpisów, więc każdy krok to osobna
   linia `[AUDIT]`.
5. **`readMaybe` i `Either String`, zero `read`.** `read "abc"` wywala program wyjątkiem, a specyfikacja
   zakazuje `read` i wymaga, żeby po błędzie REPL działał dalej. Każdy błąd to `Left "komunikat"`;
   `replLoop` wypisuje `[BLAD] komunikat` i czeka na następne polecenie.
6. **`analyze` przyjmuje tylko n ≥ 1 (`parsePositive`).** `divisors` zwraca dzielniki dodatnie, więc dla
   0 i liczb ujemnych daje `[]`. Bez tego sprawdzenia `analyze 0` pokazałoby „Perfect” (s(0) = 0 = n),
   a `analyze -5` „Abundant” (sprawdzone w GHC).
7. **`binomfact` wymaga 0 ≤ k ≤ n (`parseBinomFact`).** Tylko wtedy C(n,k) ma sens. Dla k > n różnica
   `n - k` jest ujemna, a `legendre` dla liczby ujemnej kręci się bez końca, bo ``(-1) `div` 2 = -1``
   (sprawdzone w GHC: program się zawiesza).
8. **Wzór Legendre'a zamiast liczenia C(n,k).** Specyfikacja każe liczyć wzorem Legendre'a „bez
   liczenia C(n,k)” i to ma sens: C(1000000, 500000) ma 301 027 cyfr, takiej liczby nie da się
   rozłożyć na czynniki. Wzór Legendre'a daje wykładniki prosto z n i k.
9. **`replLoop :: Bool -> IO ()` bez zmiennych.** Sygnatura jest w specyfikacji, a `IORef` jest zakazany.
   Stan `:trace` to argument: `:trace on` wywołuje `replLoop True`, każde inne polecenie wywołuje pętlę
   z tą samą wartością.
10. **`isEOF` przed `getLine`.** Przy `./hasklab < EXAMPLES.txt` plik się kończy, a `getLine` na końcu
    wejścia rzuca wyjątek `hGetLine: end of file` (sprawdzone). `isEOF` kończy pętlę bez błędu.
11. **`hFlush stdout` po `putStr "hasklab> "`.** Prompt nie kończy się znakiem nowej linii, a w terminalu
    wyjście jest wypisywane po całych liniach; bez `hFlush` prompt mógłby się pokazać dopiero po
    wpisaniu polecenia.
12. **Podział na moduły jak w specyfikacji.** `Audit` i `Engine` są czyste (bez IO), `Query` tylko
    zamienia tekst na `Command`, `Main` tylko czyta, wywołuje i wypisuje. Za brak logiki i parsowania
    w `Main.hs` są osobne punkty.
13. **Jedno `printAudited` dla wszystkich wyników.** Dzięki `Reportable a =>` ta sama funkcja wypisuje
    `NumberProfile` i `BinomResult`; każdy typ sam mówi przez `toReport`, jak zamienić się na tekst.
14. **Bez komentarzy w kodzie.** Specyfikacja ich nie wymaga; wszystko jest opisane tutaj.
15. **Bez testów i bonusów.** Do zaliczenia nie są potrzebne, a każdy dodatkowy plik to więcej kodu
    do obrony.

## 3. Jak płynie polecenie

```
hasklab> analyze 284
    │
    ▼
parseCommand   (Query.hs)    "analyze 284" ─► Right (CmdAnalyze 284)
    │                        błąd, np. "analyze abc" ─► Left "..." ─► replLoop wypisuje [BLAD] ...
    ▼
runCommand     (Main.hs)     CmdAnalyze 284 ─► analyzeNumber 284
    │
    ▼
analyzeNumber  (Engine.hs)   liczy i zapisuje kroki ─► Audit [log1, log2] profil
    │
    ▼
printAudited   (Main.hs)     przy :trace on wypisuje [AUDIT] log1, log2, potem "Wynik: " ++ toReport profil
    │
    ▼
replLoop traceOn             czeka na następne polecenie (ta sama wartość :trace)
```

## 4. Pliki w jednym zdaniu

- **`src/HaskLab/Audit.hs`** – typ `Audit` (lista logów + wynik) z instancjami Functor, Applicative,
  Monad, funkcje `tellAudit`, `runAudit`, `evalAudit` i klasa `Reportable`.
- **`src/HaskLab/Engine.hs`** – funkcje liczbowe z Instrukcji, `NumberProfile` z `analyzeNumber`
  oraz wariant E: `legendre`, `binomialPrimeExp`, `BinomResult`, `binomFactorSum`.
- **`src/HaskLab/Query.hs`** – typ `Command` i `parseCommand`, który zamienia linijkę tekstu na
  `Right polecenie` albo `Left "komunikat"`; tu jest też tekst `:help`.
- **`app/Main.hs`** – pętla: wypisz `hasklab> `, wczytaj linię, wykonaj polecenie, wypisz wynik,
  wywołaj się ponownie. Zero liczenia i parsowania.
- **`EXAMPLES.txt`** – 6 poleceń do `./hasklab < EXAMPLES.txt`.
- **`uruchom.sh`** – kompiluje i uruchamia (tryb `repl` albo `przyklady`).

## 5. Pytania, które mogą paść

- **Jak działa monada `Audit`?** To para: lista wpisów dziennika + wynik. `fmap f` zmienia wynik i nie
  rusza logów. `pure x` daje wynik bez logów. `>>=` przekazuje wynik do następnego kroku i skleja logi
  `logi1 ++ logi2`, dlatego w bloku `do` każde `tellAudit "..."` dopisuje wpis na koniec.
  `return = pure` to wymóg specyfikacji.
- **Co robi `do` w `analyzeNumber`?** To zapis kolejnych kroków, który kompilator zamienia na `>>=`.
  `let` liczy wartość bez logu, `tellAudit` dopisuje wpis, `return` daje wynik końcowy.
- **`tellAudit`, `runAudit`, `evalAudit`?** `tellAudit s = Audit [s] ()` to sam wpis bez wyniku.
  `runAudit` rozpakowuje na `(wynik, logi)`, używa jej `printAudited`. `evalAudit` daje sam wynik
  (wymagana w specyfikacji, w programie nieużywana).
- **`Reportable`?** Klasa typów „umiem zamienić się na tekst”. `printAudited` działa dla każdego typu
  z tej klasy i woła jego `toReport`.
- **Czemu `isPrime`, `fibonacci` i `evalAudit` nie są nigdzie wywoływane?** Specyfikacja wymaga ich
  w częściach 1–2, a w pełnej wersji używa ich część 3 (np. strumień `fib`). Moduły w `src/` nie mają
  listy eksportu, więc eksportują wszystko i `-Wall` nie zgłasza ich jako nieużywanych. Przydają się
  w modyfikacjach na żywo (punkt 7).
- **`Either String`?** `Left` = błąd, `Right` = wynik. W bloku `do` pierwszy `Left` przerywa resztę,
  np. w `parseBinomFact` zła liczba n kończy parsowanie od razu.
- **`readMaybe`?** `readMaybe "12"` daje `Just 12`, `readMaybe "abc"` daje `Nothing`; `parseInteger`
  zamienia to na `Right` / `Left`.
- **Czemu kolejność przypadków w `parseCommand` ma znaczenie?** `case` sprawdza od góry.
  `["analyze", nStr]` łapie dokładnie dwa słowa, `("analyze" : _)` każdą inną liczbę słów (komunikat
  „Uzycie”), a ostatnie `(slowo : _)` nieznane polecenie. Nowe polecenie musi stać przed `(slowo : _)`.
  `words` dzieli po białych znakach, więc dodatkowe spacje i windowsowe końce linii nie przeszkadzają.
- **Czemu `Integer`, a wykładniki raz `Int`, raz `Integer`?** Specyfikacja wymaga `Integer` (bez
  przepełnienia). Typy wykładników są z Instrukcji: `primeFactors :: Integer -> [(Integer, Int)]`
  (13.3), a `binomialPrimeExp` zwraca `Integer` (14.4). Stąd `NumberProfile` ma `[(Integer, Int)]`,
  a `BinomResult` ma `[(Integer, Integer)]`.
- **Leniwość?** `primes` i `fibonacci` są nieskończone; Haskell liczy tylko tyle elementów, ile ktoś
  zażąda, np. `take 10 primes` albo `takeWhile (<= n) primes`.
- **`divisors` (12.2)?** Sprawdza tylko `d` do √n (`small`), a pary `n / d` dokłada odwrócone (`large`),
  żeby wynik był rosnący. `d * d /= n`, żeby pierwiastek nie wystąpił dwa razy.
- **`classifyNumber` (12.3)?** `compare (aliquotSum n) n` daje `LT` / `EQ` / `GT`, czyli
  Deficient / Perfect / Abundant.
- **`isPrime` (13.1)?** Odrzuca liczby < 2, parzyste i podzielne przez 3, potem sprawdza tylko dzielniki
  postaci 6k ± 1 (5, 7, 11, 13, …) aż do √n.
- **`primes` (13.2)?** `2 : 3 : filter isPrimeByStream [5, 7 ..]`: każdego nieparzystego kandydata
  dzieli tylko przez znalezione już liczby pierwsze ≤ √n. Instrukcja ostrzega, że krótsze „sito
  Turnera” jest bardzo wolne.
- **`primeFactors` (13.3)?** Idzie po kolejnych liczbach pierwszych; `stripFactor` dzieli przez `p`,
  dopóki się da, i liczy wykładnik. Gdy `p * p > m`, reszta `m` jest pierwsza. 284 → `[(2,2),(71,1)]`.
- **`toDigitsBase` i `isPalindromeBase` (12.5)?** `divMod` daje (iloraz, resztę); reszty to cyfry od
  końca, więc na koniec `reverse`. Palindrom = lista cyfr równa odwróconej.
- **`error` w `toDigitsBase`?** Jest w Instrukcji, dla podstawy < 2. Program woła tę funkcję tylko
  z podstawą 10 i 2, więc `error` nigdy się nie wykona.
- **`fibonacci` (8.5)?** `1 : 1 : zipWith (+) fibonacci (drop 1 fibonacci)`: ciąg dodany do samego
  siebie przesuniętego o 1.
- **`deriving (Show, Eq)`?** Specyfikacja wymaga go dla `Audit` i `NumberClass`; `Show` daje
  `show klasa` w logach i raporcie.

## 6. Wariant E – `binomfact n k` krok po kroku

- `C(n,k) = n! / (k! · (n−k)!)`.
- Wzór Legendre'a: wykładnik liczby pierwszej p w n! to ⌊n/p⌋ + ⌊n/p²⌋ + ⌊n/p³⌋ + … W kodzie `legendre`
  dzieli n przez p, dopóki coś zostaje, i sumuje kolejne ilorazy.
- Wykładnik p w C(n,k): `binomialPrimeExp n k p = legendre n p - legendre k p - legendre (n - k) p`.
- `binomFactorSum` bierze liczby pierwsze ≤ n, zostawia te z wykładnikiem > 0, dla każdej dopisuje log
  (`mapM_` wykonuje `tellAudit` dla każdej pary) i sumuje `p * e`.
- Przykład 10 3: dla p = 2 mamy `legendre 10 2` = 5 + 2 + 1 = 8, `legendre 3 2` = 1, `legendre 7 2` =
  3 + 1 = 4, więc 8 − 1 − 4 = 3. Razem C(10,3) = 120 = 2³ · 3 · 5, suma 2·3 + 3·1 + 5·1 = 14.
- ``acc `seq` ...`` w `legendre` wymusza policzenie sumy od razu, zamiast budować łańcuch
  niepoliczonych dodawań.

## 7. Modyfikacje na żywo (sprawdzone, kompilują się bez ostrzeżeń)

Przykłady ze specyfikacji (nowy predykat w ONP, operator XOR) dotyczą części 3, której nie mamy.
U nas odpowiednikiem jest nowy krok w Audit, nowe pole w profilu albo nowa komenda w `Query.hs`.

### Nowy krok w Audit

W `analyzeNumber`, np. po logu faktoryzacji, dopisać:

```haskell
  tellAudit ("Dzielniki: " ++ show (divisors n))
```

### Nowa informacja w profilu liczby (czy pierwsza)

```haskell
-- rekord NumberProfile, po npPal2:
  , npPrime   :: Bool
-- analyzeNumber, return:
  return (NumberProfile n klasa czynniki (isPalindromeBase 10 n) (isPalindromeBase 2 n) (isPrime n))
-- toReport, na końcu:
      ++ " | Pierwsza: " ++ takNie (npPrime p)
```

### Nowa komenda `fib <k>` (pierwsze k liczb Fibonacciego)

```haskell
-- Query.hs, typ Command:
  | CmdFib Int
-- Query.hs, parseCommand, przed ostatnim przypadkiem (slowo : _):
  ["fib", kStr] -> case readMaybe kStr of
    Just k  -> Right (CmdFib k)
    Nothing -> Left ("Niepoprawna liczba: " ++ kStr)
  ("fib" : _) -> Left "Uzycie: fib <k>"
-- Main.hs, runCommand:
  CmdFib k -> do
    print (take k fibonacci)
    replLoop traceOn
-- Main.hs, import:
import HaskLab.Engine (analyzeNumber, binomFactorSum, fibonacci)
```

Po każdej zmianie: `ghc -O2 -Wall -isrc --make app/Main.hs -o hasklab` (musi być 0 ostrzeżeń).

## 8. Uruchamianie

| Gdzie | Polecenie |
|---|---|
| kompilacja | `ghc -O2 -Wall -isrc --make app/Main.hs -o hasklab` |
| Git Bash, Linux | `./hasklab` oraz `./hasklab < EXAMPLES.txt` |
| PowerShell | `.\hasklab.exe` oraz `cmd /c ".\hasklab.exe < EXAMPLES.txt"` |
| skrypt (tylko Git Bash, Linux) | `bash uruchom.sh` albo `bash uruchom.sh przyklady` |

- W PowerShellu nie używać `Get-Content EXAMPLES.txt | .\hasklab.exe`. PowerShell 5.1 przy konsoli
  w UTF-8 dokleja na początku niewidoczny znak BOM i pierwsze polecenie kończy się „Nieznane polecenie”
  (sprawdzone).
- W PowerShellu `bash` uruchamia WSL, nie Git Bash, a tam zwykle nie ma GHC. Skrypt odpalać w Git Bash.
- Kompilacja tworzy pliki `.o`, `.hi` i `hasklab.exe`; są w `.gitignore`, nie wrzucamy ich.

## 9. Ograniczenia, o które mogą zapytać

- **Czas dla dużych liczb.** Zmierzone u nas (z `-O2`): liczby do 13 cyfr poniżej sekundy, 14-cyfrowa
  liczba pierwsza ok. 2 s, 15-cyfrowa ok. 8 s, 16-cyfrowa ok. 35 s. `binomfact 1000000 500000` poniżej
  sekundy, `binomfact 5000000 2500000` ok. 4 s. Powód: dzielenie próbne do √n z Instrukcji.
  Specyfikacja mówi, że chodzi o architekturę, nie o optymalizację.
- **Brak zapytań ONP i predykatów wariantu.** Świadoma decyzja, uzasadnienie w punkcie 2.
