-- | Laws of folds.
--
-- Concept: /recursion and folds/ (see @concepts/recursion-folds.md@).  The two
-- equations say what a right fold over a list is: it replaces every @:@ with
-- the folding function and the final @[]@ with the seed, and nothing else.  A
-- fold is a function, so the first law is checked pointwise: at every list
-- both sides must agree.
module Canon.RecursionFolds
  ( laws
  ) where

import Test.QuickCheck (Fun, Property, applyFun, property)

-- | @foldr (:) [] xs = xs@: folding with the two list constructors rebuilds
-- the list, so @foldr (:) [] = id@.
foldrConsIsId :: [Integer] -> Bool
foldrConsIsId xs = foldr (:) [] xs == xs

-- | Fusion: @foldr f z (map g xs) = foldr (f . g) z xs@.  Mapping and then
-- folding is one single fold, with no intermediate list.
foldrMapFusion :: Fun Int (Fun Integer Integer) -> Integer -> Fun Bool Int -> [Bool] -> Bool
foldrMapFusion f z g xs =
  foldr f' z (map g' xs) == foldr (f' . g') z xs
  where
    f' = applyFun2 f
    g' = applyFun g

-- | QuickCheck's 'Fun' for a function of two arguments.
applyFun2 :: Fun a (Fun b c) -> a -> b -> c
applyFun2 f x y = applyFun (applyFun f x) y

-- | The laws of this module, with the name each one prints.
laws :: [(String, Property)]
laws =
  [ ("foldr (:) [] = id, pointwise", property foldrConsIsId)
  , ("fusion: foldr f z . map g = foldr (f . g) z, pointwise", property foldrMapFusion)
  ]
