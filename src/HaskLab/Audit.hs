module HaskLab.Audit where

data Audit a = Audit [String] a
  deriving (Show, Eq)

instance Functor Audit where
  fmap f (Audit logi x) = Audit logi (f x)

instance Applicative Audit where
  pure x = Audit [] x
  Audit logi1 f <*> Audit logi2 x = Audit (logi1 ++ logi2) (f x)

instance Monad Audit where
  return = pure
  Audit logi1 x >>= f = case f x of
    Audit logi2 y -> Audit (logi1 ++ logi2) y

tellAudit :: String -> Audit ()
tellAudit wpis = Audit [wpis] ()

runAudit :: Audit a -> (a, [String])
runAudit (Audit logi x) = (x, logi)

evalAudit :: Audit a -> a
evalAudit (Audit _ x) = x

class Reportable a where
  toReport :: a -> String
