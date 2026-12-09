#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

if ! command -v ghc >/dev/null 2>&1; then
    echo "Brak kompilatora GHC (ghc). Zainstaluj go np. przez ghcup: https://www.haskell.org/ghcup/" >&2
    exit 1
fi

ghc -O2 -Wall -isrc --make app/Main.hs -o hasklab

case "${1:-repl}" in
    repl)      ./hasklab ;;
    przyklady) ./hasklab < EXAMPLES.txt ;;
    *)         echo "Użycie: bash uruchom.sh [repl|przyklady]" >&2; exit 1 ;;
esac
