module Main (main) where

import System.IO (hFlush, isEOF, stdout)

import HaskLab.Audit
import HaskLab.Engine (analyzeNumber, binomFactorSum)
import HaskLab.Query

main :: IO ()
main = do
  putStrLn "HaskLab - wpisz :help, aby zobaczyc liste polecen."
  replLoop False

replLoop :: Bool -> IO ()
replLoop traceOn = do
  putStr "hasklab> "
  hFlush stdout
  koniec <- isEOF
  if koniec
    then putStrLn ""
    else do
      linia <- getLine
      case parseCommand linia of
        Left blad -> do
          putStrLn ("[BLAD] " ++ blad)
          replLoop traceOn
        Right polecenie -> runCommand traceOn polecenie

runCommand :: Bool -> Command -> IO ()
runCommand traceOn polecenie = case polecenie of
  CmdQuit -> putStrLn "Do widzenia!"
  CmdEmpty -> replLoop traceOn
  CmdHelp -> do
    putStr helpText
    replLoop traceOn
  CmdTrace True -> do
    putStrLn "[INFO] Sledzenie monady Audit: WLACZONE"
    replLoop True
  CmdTrace False -> do
    putStrLn "[INFO] Sledzenie monady Audit: WYLACZONE"
    replLoop False
  CmdAnalyze n -> do
    printAudited traceOn (analyzeNumber n)
    replLoop traceOn
  CmdBinomFact n k -> do
    printAudited traceOn (binomFactorSum n k)
    replLoop traceOn

printAudited :: Reportable a => Bool -> Audit a -> IO ()
printAudited traceOn audyt = do
  let (wynik, logi) = runAudit audyt
  if traceOn
    then mapM_ (\wpis -> putStrLn ("[AUDIT] " ++ wpis)) logi
    else return ()
  putStrLn ("Wynik: " ++ toReport wynik)
