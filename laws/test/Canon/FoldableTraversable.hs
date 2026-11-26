-- | Laws of 'Traversable', and the bridge from it to 'Foldable'.
--
-- Concept: /Foldable and Traversable/ (see
-- @concepts/foldable-traversable.md@).  The two equations are the ones the
-- Typeclassopedia lists (@../official/typeclassopedia/typeclassopedia.md@,
-- Traversable, Laws).  The third says that 'Foldable' follows from
-- 'Traversable': a fold is a traversal whose only effect is writing, and the
-- written values are gathered afterwards.  Each law is an equality between
-- functions, so each is checked pointwise: at every value both sides must
-- agree.
--
-- Each entry of 'laws' fixes the structure and the effects with a type
-- signature, because the equations are polymorphic and the properties are not.
-- The list applicative multiplies the number of results, so it is only paired
-- with structures that hold at most one element: over a list of @n@ elements
-- with @k@ results each, the traversal has @k^n@ results and never finishes.
module Canon.FoldableTraversable
  ( laws
  ) where

import Data.Functor.Compose (Compose (..))
import Data.Functor.Identity (Identity (..))
import Data.Monoid (Sum)
import Test.QuickCheck (Fun, Property, applyFun, property)

-- | Identity: @traverse Identity x = Identity x@.  A traversal with no effect
-- does nothing.
traverseIdentity :: (Traversable t, Eq (t a)) => t a -> Bool
traverseIdentity x = traverse Identity x == Identity x

-- | Composition:
-- @traverse (Compose . fmap g . f) x = Compose (fmap (traverse g) (traverse f x))@.
-- Traversing with two effects at once is the same as traversing twice: first
-- with @f@ (the outer applicative), then with @g@ (the inner one).
traverseComposition
  :: (Traversable t, Applicative f, Applicative g, Eq (f (g (t c))))
  => (a -> f b)
  -> (b -> g c)
  -> t a
  -> Bool
traverseComposition f g x =
  traverse (\a -> Compose (fmap g (f a))) x
    == Compose (fmap (traverse g) (traverse f x))

-- | 'Foldable' through 'Traversable':
-- @foldMap f x = foldMap id (runIdentity (traverse (Identity . f) x))@.
foldMapThroughTraverse :: (Traversable t, Monoid m, Eq m) => (a -> m) -> t a -> Bool
foldMapThroughTraverse f x =
  foldMap f x == foldMap id (runIdentity (traverse (Identity . f) x))

-- | Composition, with QuickCheck-generated effectful functions.
traverseCompositionOn
  :: (Traversable t, Applicative f, Applicative g, Eq (f (g (t c))))
  => Fun a (f b)
  -> Fun b (g c)
  -> t a
  -> Bool
traverseCompositionOn f g x = traverseComposition (applyFun f) (applyFun g) x

-- | 'Foldable' through 'Traversable', with a QuickCheck-generated function.
foldMapThroughTraverseOn :: (Traversable t, Monoid m, Eq m) => Fun a m -> t a -> Bool
foldMapThroughTraverseOn f x = foldMapThroughTraverse (applyFun f) x

-- | The laws of this module, with the name each one prints.
laws :: [(String, Property)]
laws =
  [ ("traverse identity · []", property (traverseIdentity :: [Int] -> Bool))
  , ("traverse identity · Maybe", property (traverseIdentity :: Maybe Int -> Bool))
  , ("traverse identity · Either String", property (traverseIdentity :: Either String Int -> Bool))
  , ("traverse composition · [] (Maybe, then Either String)", property (traverseCompositionOn :: Fun Int (Maybe Bool) -> Fun Bool (Either String Integer) -> [Int] -> Bool))
  , ("traverse composition · Maybe ([], then Maybe)", property (traverseCompositionOn :: Fun Int [Bool] -> Fun Bool (Maybe Integer) -> Maybe Int -> Bool))
  , ("traverse composition · Either String (Identity, then [])", property (traverseCompositionOn :: Fun Int (Identity Bool) -> Fun Bool [Integer] -> Either String Int -> Bool))
  , ("foldMap through traverse · []", property (foldMapThroughTraverseOn :: Fun Int (Sum Integer) -> [Int] -> Bool))
  , ("foldMap through traverse · Maybe", property (foldMapThroughTraverseOn :: Fun Int (Sum Integer) -> Maybe Int -> Bool))
  , ("foldMap through traverse · Either String", property (foldMapThroughTraverseOn :: Fun Int (Sum Integer) -> Either String Int -> Bool))
  ]
