-- | Laws of currying and uncurrying.
--
-- Concept: /currying/ (see @concepts/currying.md@).  @curry@ and @uncurry@
-- move a function between its curried form @a -> b -> c@ and its uncurried
-- form @(a, b) -> c@.  Functions cannot be compared for equality, so each
-- round-trip is checked pointwise: at every argument both sides must agree.
module Canon.Currying
  ( laws
  ) where

import Test.QuickCheck (Fun, Property, applyFun, property)

-- | QuickCheck's 'Fun' for a function of two arguments.
applyFun2 :: Fun a (Fun b c) -> a -> b -> c
applyFun2 f x y = applyFun (applyFun f x) y

-- | @curry (uncurry f) x y = f x y@: currying back a function that was just
-- uncurried gives the original function, at every pair of arguments.
curryAfterUncurry :: Fun Int (Fun Bool Integer) -> Int -> Bool -> Bool
curryAfterUncurry f x y =
  curry (uncurry (applyFun2 f)) x y == applyFun2 f x y

-- | @uncurry (curry g) p = g p@: the other round-trip, at every pair.
uncurryAfterCurry :: Fun (Int, Bool) Integer -> (Int, Bool) -> Bool
uncurryAfterCurry g p = uncurry (curry (applyFun g)) p == applyFun g p

-- | The laws of this module, with the name each one prints.
laws :: [(String, Property)]
laws =
  [ ("curry after uncurry, pointwise", property curryAfterUncurry)
  , ("uncurry after curry, pointwise", property uncurryAfterCurry)
  ]
