# HaskLab – funkcyjny silnik teorii liczb

Interaktywny REPL w Haskellu do analizy liczb (klasyfikacja dzielnikowa, rozkład na czynniki
pierwsze, palindromy w bazie 10 i 2) z własną monadą audytu `Audit`, która zapisuje kolejne
kroki obliczeń. Wariant grupowy: **E**.

## Zakres

Zrealizowane części specyfikacji:

- **1** – monada `Audit` (Functor, Applicative, Monad) z `tellAudit`, `runAudit`, `evalAudit` i klasa `Reportable`
- **2** – rdzeń teorii liczb (`HaskLab.Engine`) i profil liczby `analyzeNumber`
- **4** – komenda wariantu E `binomfact <n> <k>` (suma czynników pierwszych C(n,k) wzorem Legendre'a)
- **5** – interaktywny REPL (`app/Main.hs`) z `:trace`, `:help`, `:quit` i obsługą błędów
- **6** – jawne sygnatury, 0 ostrzeżeń `-Wall`, plik `EXAMPLES.txt`

Niezrealizowane: część 3 (język zapytań ONP), predykaty wariantu E (`squarefree`, `sigma2sq`)
oraz rozszerzenia z części 7.

Funkcje liczbowe w `Engine.hs` pochodzą z Instrukcji Laboratoryjnej (rozdz. 8.5, 12.2, 12.3,
12.5, 13.1–13.3, 14.4). Program korzysta wyłącznie z pakietu `base`.

## Uruchomienie

Wymagany kompilator GHC 9.x (np. z [ghcup](https://www.haskell.org/ghcup/)). Polecenia wykonujemy
w katalogu głównym projektu.

Kompilacja (0 ostrzeżeń):

```bash
ghc -O2 -Wall -isrc --make app/Main.hs -o hasklab
```

Tryb interaktywny i przykłady z pliku (Linux, macOS, Git Bash):

```bash
./hasklab
./hasklab < EXAMPLES.txt
```

To samo w PowerShellu:

```powershell
.\hasklab.exe
cmd /c ".\hasklab.exe < EXAMPLES.txt"
```

Skrypt `uruchom.sh` (Linux, macOS, Git Bash) kompiluje program i uruchamia go: `bash uruchom.sh`
w trybie interaktywnym, `bash uruchom.sh przyklady` z poleceniami z `EXAMPLES.txt`.

## Polecenia REPL

| Polecenie | Opis |
|---|---|
| `analyze <n>` | klasa liczby, rozkład na czynniki, palindromy w bazie 10 i 2 (n ≥ 1) |
| `binomfact <n> <k>` | suma czynników pierwszych C(n,k) wzorem Legendre'a, wariant E (0 ≤ k ≤ n) |
| `:trace on` / `:trace off` | włącza / wyłącza wypisywanie dziennika `Audit` |
| `:help`, `:quit` | pomoc, wyjście |

```
hasklab> :trace on
[INFO] Sledzenie monady Audit: WLACZONE
hasklab> analyze 284
[AUDIT] Klasyfikacja dzielnikowa: Deficient (s(284) = 220)
[AUDIT] Faktoryzacja: [(2,2),(71,1)]
Wynik: 284 | Klasa: Deficient | Czynniki: [(2,2),(71,1)] | Palindrom(10/2): Nie/Nie
hasklab> binomfact 10 3
[AUDIT] Rozklad C(10,3) wzorem Legendre'a
[AUDIT] p = 2: wykladnik 3
[AUDIT] p = 3: wykladnik 1
[AUDIT] p = 5: wykladnik 1
[AUDIT] Suma czynnikow: 14
Wynik: C(10,3) | Czynniki: [(2,3),(3,1),(5,1)] | Suma czynnikow pierwszych: 14
```

## Struktura

```
src/HaskLab/Audit.hs    monada Audit i klasa Reportable
src/HaskLab/Engine.hs   dzielniki, klasyfikacja, liczby pierwsze, cyfry, Fibonacci,
                        analyzeNumber oraz komenda wariantu E
src/HaskLab/Query.hs    typ Command i parser poleceń (Either, readMaybe)
app/Main.hs             cienka pętla REPL (IO)
EXAMPLES.txt            6 przykładowych poleceń
uruchom.sh              kompilacja i uruchomienie
```
