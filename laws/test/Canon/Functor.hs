-- | Laws of 'Functor'.
--
-- Concept: /Functor/ (see @concepts/functor.md@).  The two equations are the
-- ones the Typeclassopedia lists (@../official/typeclassopedia/typeclassopedia.md@,
-- Functor, Laws): together they say that @fmap g@ changes the elements of a
-- structure and never its shape.  Both are equalities between functions, so
-- both are checked pointwise: at every value both sides must agree.
module Canon.Functor
  ( laws
  ) where

import Test.QuickCheck (Fun, Property, applyFun, property)

-- | Identity: @fmap id x = x@.
identity :: (Functor t, Eq (t a)) => t a -> Bool
identity x = fmap id x == x

-- | Composition: @fmap f (fmap g x) = fmap (f . g) x@.
composition :: (Functor t, Eq (t c)) => (b -> c) -> (a -> b) -> t a -> Bool
composition f g x = fmap f (fmap g x) == fmap (f . g) x

-- | Composition, with QuickCheck-generated functions.
compositionOn :: (Functor t, Eq (t c)) => Fun b c -> Fun a b -> t a -> Bool
compositionOn f g x = composition (applyFun f) (applyFun g) x

-- | The laws of this module, with the name each one prints.
laws :: [(String, Property)]
laws =
  [ ("identity · Maybe", property (identity :: Maybe Int -> Bool))
  , ("composition · Maybe", property (compositionOn :: Fun Bool Integer -> Fun Int Bool -> Maybe Int -> Bool))
  , ("identity · Either String", property (identity :: Either String Int -> Bool))
  , ("composition · Either String", property (compositionOn :: Fun Bool Integer -> Fun Int Bool -> Either String Int -> Bool))
  , ("identity · []", property (identity :: [Int] -> Bool))
  , ("composition · []", property (compositionOn :: Fun Bool Integer -> Fun Int Bool -> [Int] -> Bool))
  , ("identity · (,) String", property (identity :: (String, Int) -> Bool))
  , ("composition · (,) String", property (compositionOn :: Fun Bool Integer -> Fun Int Bool -> (String, Int) -> Bool))
  ]
