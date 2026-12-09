module HaskLab.Engine where

import HaskLab.Audit

divisors :: Integer -> [Integer]
divisors n
  | n <= 0    = []
  | otherwise = small ++ reverse large
  where
    small = [d | d <- takeWhile (\x -> x * x <= n) [1 ..], n `mod` d == 0]
    large = [n `div` d | d <- small, d * d /= n]

properDivisors :: Integer -> [Integer]
properDivisors n = filter (< n) (divisors n)

aliquotSum :: Integer -> Integer
aliquotSum n = sum (properDivisors n)

data NumberClass = Deficient | Perfect | Abundant deriving (Show, Eq)

classifyNumber :: Integer -> NumberClass
classifyNumber n = case compare (aliquotSum n) n of
  LT -> Deficient
  EQ -> Perfect
  GT -> Abundant

toDigitsBase :: Integer -> Integer -> [Integer]
toDigitsBase b n
  | b < 2     = error "Podstawa systemu musi wynosic co najmniej 2"
  | n == 0    = [0]
  | otherwise = reverse (go n)
  where
    go 0 = []
    go m = let (q, r) = m `divMod` b in r : go q

isPalindromeBase :: Integer -> Integer -> Bool
isPalindromeBase b n = let ds = toDigitsBase b n in ds == reverse ds

isPrime :: Integer -> Bool
isPrime n
  | n < 2                    = False
  | n == 2 || n == 3         = True
  | even n || n `mod` 3 == 0 = False
  | otherwise                = go 5
  where
    go d
      | d * d > n                              = True
      | n `mod` d == 0 || n `mod` (d + 2) == 0 = False
      | otherwise                              = go (d + 6)

primes :: [Integer]
primes = 2 : 3 : filter isPrimeByStream [5, 7 ..]
  where
    isPrimeByStream n = all (\p -> n `mod` p /= 0) (takeWhile (\p -> p * p <= n) primes)

primeFactors :: Integer -> [(Integer, Int)]
primeFactors n
  | n < 2     = []
  | otherwise = go n primes
  where
    go 1 _ = []
    go m (p : restPs)
      | p * p > m      = [(m, 1)]
      | m `mod` p == 0 = let (e, m') = stripFactor m p 0 in (p, e) : go m' restPs
      | otherwise      = go m restPs
    go _ [] = []

    stripFactor m p acc
      | m `mod` p == 0 = stripFactor (m `div` p) p (acc + 1)
      | otherwise      = (acc, m)

fibonacci :: [Integer]
fibonacci = 1 : 1 : zipWith (+) fibonacci (drop 1 fibonacci)

data NumberProfile = NumberProfile
  { npValue   :: Integer
  , npClass   :: NumberClass
  , npFactors :: [(Integer, Int)]
  , npPal10   :: Bool
  , npPal2    :: Bool
  }
  deriving (Show, Eq)

analyzeNumber :: Integer -> Audit NumberProfile
analyzeNumber n = do
  let s     = aliquotSum n
      klasa = classifyNumber n
  tellAudit ("Klasyfikacja dzielnikowa: " ++ show klasa ++ " (s(" ++ show n ++ ") = " ++ show s ++ ")")
  let czynniki = primeFactors n
  tellAudit ("Faktoryzacja: " ++ show czynniki)
  return (NumberProfile n klasa czynniki (isPalindromeBase 10 n) (isPalindromeBase 2 n))

instance Reportable NumberProfile where
  toReport p =
    show (npValue p)
      ++ " | Klasa: " ++ show (npClass p)
      ++ " | Czynniki: " ++ show (npFactors p)
      ++ " | Palindrom(10/2): " ++ takNie (npPal10 p) ++ "/" ++ takNie (npPal2 p)

takNie :: Bool -> String
takNie True  = "Tak"
takNie False = "Nie"

legendre :: Integer -> Integer -> Integer
legendre n p = go (n `div` p) 0
  where
    go 0 acc = acc
    go q acc = acc `seq` go (q `div` p) (acc + q)

binomialPrimeExp :: Integer -> Integer -> Integer -> Integer
binomialPrimeExp n k p = legendre n p - legendre k p - legendre (n - k) p

data BinomResult = BinomResult
  { brN       :: Integer
  , brK       :: Integer
  , brFactors :: [(Integer, Integer)]
  , brSum     :: Integer
  }
  deriving (Show, Eq)

binomFactorSum :: Integer -> Integer -> Audit BinomResult
binomFactorSum n k = do
  tellAudit ("Rozklad C(" ++ show n ++ "," ++ show k ++ ") wzorem Legendre'a")
  let czynniki = [(p, e) | p <- takeWhile (<= n) primes, let e = binomialPrimeExp n k p, e > 0]
  mapM_ (\(p, e) -> tellAudit ("p = " ++ show p ++ ": wykladnik " ++ show e)) czynniki
  let suma = sum [p * e | (p, e) <- czynniki]
  tellAudit ("Suma czynnikow: " ++ show suma)
  return (BinomResult n k czynniki suma)

instance Reportable BinomResult where
  toReport r =
    "C(" ++ show (brN r) ++ "," ++ show (brK r) ++ ")"
      ++ " | Czynniki: " ++ show (brFactors r)
      ++ " | Suma czynnikow pierwszych: " ++ show (brSum r)
