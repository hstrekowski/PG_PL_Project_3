module HaskLab.Query where

import Text.Read (readMaybe)

data Command
  = CmdAnalyze Integer
  | CmdBinomFact Integer Integer
  | CmdTrace Bool
  | CmdHelp
  | CmdQuit
  | CmdEmpty
  deriving (Show, Eq)

parseInteger :: String -> Either String Integer
parseInteger s = case readMaybe s of
  Just n  -> Right n
  Nothing -> Left ("Niepoprawna liczba calkowita: " ++ s)

parsePositive :: String -> Either String Integer
parsePositive s = do
  n <- parseInteger s
  if n >= 1 then Right n else Left ("Wymagana liczba dodatnia: " ++ s)

parseCommand :: String -> Either String Command
parseCommand linia = case words linia of
  []                        -> Right CmdEmpty
  [":quit"]                 -> Right CmdQuit
  [":help"]                 -> Right CmdHelp
  [":trace", "on"]          -> Right (CmdTrace True)
  [":trace", "off"]         -> Right (CmdTrace False)
  (":trace" : _)            -> Left "Uzycie: :trace on|off"
  ["analyze", nStr]         -> CmdAnalyze <$> parsePositive nStr
  ("analyze" : _)           -> Left "Uzycie: analyze <n>"
  ["binomfact", nStr, kStr] -> parseBinomFact nStr kStr
  ("binomfact" : _)         -> Left "Uzycie: binomfact <n> <k>"
  (slowo : _)               -> Left ("Nieznane polecenie: " ++ slowo ++ " (wpisz :help)")

parseBinomFact :: String -> String -> Either String Command
parseBinomFact nStr kStr = do
  n <- parseInteger nStr
  k <- parseInteger kStr
  if 0 <= k && k <= n
    then Right (CmdBinomFact n k)
    else Left "binomfact wymaga 0 <= k <= n"

helpText :: String
helpText = unlines
  [ "Komendy:"
  , "  analyze <n>          profil liczby n"
  , "  binomfact <n> <k>    suma czynnikow pierwszych C(n,k) (wariant E)"
  , "  :trace on|off        wlacza/wylacza dziennik Audit"
  , "  :help                ta pomoc"
  , "  :quit                wyjscie"
  ]
