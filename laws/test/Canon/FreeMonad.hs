-- | Monad laws for the free monad.
--
-- Concept: /free monad/ (see @concepts/free-monad-tagless-final.md@).  The
-- structure is 'Canon.Free.Free'.  The three equations are the ones the
-- Typeclassopedia lists for any 'Monad'
-- (@../official/typeclassopedia/typeclassopedia.md@, Monad, Laws).  They are
-- checked over a small toy instruction functor that has the three shapes an
-- instruction can have: no continuation, one, or two.
--
-- Each entry of 'laws' fixes the monad with a type signature, because the
-- equations are polymorphic and the properties are not.
module Canon.FreeMonad
  ( laws
  ) where

import Canon.Free (Free (..))
import Test.QuickCheck
  ( Arbitrary (arbitrary, shrink)
  , Fun
  , Property
  , applyFun
  , frequency
  , property
  , sized
  )

-- | The toy instruction set: @Exit@ stops for good, @Next@ has one
-- continuation, @Branch@ has two.
data Toy a
  = Exit
  | Next a
  | Branch a a
  deriving (Show, Eq)

instance Functor Toy where
  fmap _ Exit = Exit
  fmap f (Next a) = Next (f a)
  fmap f (Branch a b) = Branch (f a) (f b)

-- | Programs of any depth and shape: the generator is driven by QuickCheck's
-- size parameter, and a program is usually short.
instance Arbitrary a => Arbitrary (Free Toy a) where
  arbitrary = sized tree
    where
      tree n
        | n <= 0 = Pure <$> arbitrary
        | otherwise =
            frequency
              [ (4, Pure <$> arbitrary)
              , (1, pure (Free Exit))
              , (2, Free . Next <$> tree (n - 1))
              , (1, Free <$> (Branch <$> tree (n - 1) <*> tree (n - 1)))
              ]
  shrink (Pure a) = Pure <$> shrink a
  shrink (Free Exit) = []
  shrink (Free (Next t)) = t : (Free . Next <$> shrink t)
  shrink (Free (Branch l r)) =
    [Free (Next l), Free (Next r), l, r]
      ++ [Free (Branch l' r) | l' <- shrink l]
      ++ [Free (Branch l r') | r' <- shrink r]

-- | Left identity: @return a >>= k = k a@.
leftIdentity :: (Monad m, Eq (m b)) => a -> (a -> m b) -> Bool
leftIdentity a k = (return a >>= k) == k a

-- | Right identity: @m >>= return = m@.
rightIdentity :: (Monad m, Eq (m a)) => m a -> Bool
rightIdentity m = (m >>= return) == m

-- | Associativity: @(m >>= k) >>= h = m >>= (\x -> k x >>= h)@.
associativity :: (Monad m, Eq (m c)) => m a -> (a -> m b) -> (b -> m c) -> Bool
associativity m k h = ((m >>= k) >>= h) == (m >>= (\x -> (k x >>= h)))

-- | The laws of this module, with the name each one prints.  Continuations are
-- QuickCheck-generated functions.
laws :: [(String, Property)]
laws =
  [ ("left identity · Free Toy", property ((\a k -> leftIdentity a (applyFun k)) :: Int -> Fun Int (Free Toy Integer) -> Bool))
  , ("right identity · Free Toy", property (rightIdentity :: Free Toy Int -> Bool))
  , ("associativity · Free Toy", property ((\m k h -> associativity m (applyFun k) (applyFun h)) :: Free Toy Int -> Fun Int (Free Toy Bool) -> Fun Bool (Free Toy Integer) -> Bool))
  ]
