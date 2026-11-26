-- | The oracle of the Canon.
--
-- Every module under @Canon@ exports a @laws@ list: one named 'Property' per
-- law and per structure.  This runner evaluates each one with QuickCheck's
-- 'quickCheckWithResult', prints one line per law, and exits with a non-zero
-- status when any of them fails or does not finish in time.  There is no test
-- framework on purpose.
module Main (main) where

import qualified Canon.Applicative as Applicative
import qualified Canon.Composition as Composition
import qualified Canon.Currying as Currying
import qualified Canon.FoldableTraversable as FoldableTraversable
import qualified Canon.FreeMonad as FreeMonad
import qualified Canon.Functor as Functor
import qualified Canon.Monad as Monad
import qualified Canon.MaybeEither as MaybeEither
import qualified Canon.RecursionFolds as RecursionFolds
import qualified Canon.SemigroupMonoid as SemigroupMonoid
import Data.List (intercalate)
import System.Exit (exitFailure)
import System.Timeout (timeout)
import Test.QuickCheck
  ( Args (chatty, maxSize)
  , Property
  , Result (..)
  , isSuccess
  , quickCheckWithResult
  , stdArgs
  )
import Text.Printf (printf)

-- | QuickCheck's defaults with two changes.  Muted (@chatty = False@), so each
-- law prints exactly one line, through this runner.  And generated values are
-- capped at size 50: the laws over lists multiply the sizes of their arguments
-- (three lists give a cube), and at size 100 a single law took seconds.
args :: Args
args = stdArgs { chatty = False, maxSize = 50 }

-- | A law has this many microseconds to finish.  The whole suite takes a few
-- seconds; a law that needs more is stuck on generated cases that are too
-- big, and it must fail instead of hanging the oracle.
perLawMicros :: Int
perLawMicros = 60_000_000

-- | What is printed when a law does not finish in time.
timeoutMessage :: String
timeoutMessage =
  "TIMEOUT after "
    ++ show (perLawMicros `div` 1_000_000)
    ++ "s: the generated cases are too big for this law (see laws/README.md)"

-- | Every law, grouped by the concept it belongs to, in the Canon's order.
canon :: [(String, [(String, Property)])]
canon =
  [ ("Currying", Currying.laws)
  , ("Composition", Composition.laws)
  , ("MaybeEither", MaybeEither.laws)
  , ("RecursionFolds", RecursionFolds.laws)
  , ("Functor", Functor.laws)
  , ("Applicative", Applicative.laws)
  , ("Monad", Monad.laws)
  , ("SemigroupMonoid", SemigroupMonoid.laws)
  , ("FoldableTraversable", FoldableTraversable.laws)
  , ("FreeMonad", FreeMonad.laws)
  ]

-- | Human-readable outcome of one law.
outcome :: Result -> String
outcome Success {numTests = n} = "passed " ++ show n ++ " tests"
outcome Failure {numTests = n, failingTestCase = counterexample} =
  "FAILED after " ++ show n ++ " tests, smallest counterexample: " ++ unwords counterexample
outcome GaveUp {numTests = n} = "GAVE UP after " ++ show n ++ " tests"
outcome NoExpectedFailure {numTests = n} =
  "FAILED: a failure was expected and none was found in " ++ show n ++ " tests"

-- | Run one law and print its line.
run :: (String, String, Property) -> IO (String, String, Bool)
run (concept, law, p) = do
  r <- timeout perLawMicros (quickCheckWithResult args p)
  let ok = maybe False isSuccess r
  printf "%-4s %-19s %-56s %s\n" (if ok then "PASS" else "FAIL" :: String) concept law (maybe timeoutMessage outcome r)
  pure (concept, law, ok)

-- | Run every law, then print the summary and set the exit status.
main :: IO ()
main = do
  printf "%-4s %-19s %-56s %s\n" ("RES" :: String) ("CONCEPT" :: String) ("LAW" :: String) ("OUTCOME" :: String)
  results <-
    traverse
      run
      [ (concept, law, p)
      | (concept, laws) <- canon
      , (law, p) <- laws
      ]
  let failed =
        [ concept ++ " -- " ++ law
        | (concept, law, False) <- results
        ]
      total = length results
  printf "%d laws, %d passed, %d failed\n" total (total - length failed) (length failed)
  case failed of
    [] -> pure ()
    _ -> do
      putStrLn ("Failed: " ++ intercalate "; " failed)
      exitFailure
