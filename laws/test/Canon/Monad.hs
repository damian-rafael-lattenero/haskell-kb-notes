-- | Laws of 'Monad'.
--
-- Concept: /Monad/ (see @concepts/monad.md@).  The six equations are the ones
-- the Typeclassopedia lists (@../official/typeclassopedia/typeclassopedia.md@,
-- Monad, Laws): three with @(>>=)@ and the same three rewritten with @(>=>)@,
-- where they say that @return@ is an identity and @(>=>)@ is associative.  The
-- laws about functions are checked pointwise: at every argument both sides
-- agree.
--
-- Each entry of 'laws' fixes the monad with a type signature: the equations
-- are polymorphic, the properties are not.
module Canon.Monad
  ( laws
  ) where

import Control.Monad ((>=>))
import Test.QuickCheck (Fun, Property, applyFun, property)

-- | Left identity: @return a >>= k = k a@.
leftIdentity :: (Monad m, Eq (m b)) => a -> (a -> m b) -> Bool
leftIdentity a k = (return a >>= k) == k a

-- | Right identity: @m >>= return = m@.
rightIdentity :: (Monad m, Eq (m a)) => m a -> Bool
rightIdentity m = (m >>= return) == m

-- | Associativity: @(m >>= k) >>= h = m >>= (\x -> k x >>= h)@.
associativity :: (Monad m, Eq (m c)) => m a -> (a -> m b) -> (b -> m c) -> Bool
associativity m k h = ((m >>= k) >>= h) == (m >>= (\x -> (k x >>= h)))

-- | Left identity with @(>=>)@: @(return >=> k) a = k a@.
kleisliLeftIdentity :: (Monad m, Eq (m b)) => (a -> m b) -> a -> Bool
kleisliLeftIdentity k a = (return >=> k) a == k a

-- | Right identity with @(>=>)@: @(k >=> return) a = k a@.
kleisliRightIdentity :: (Monad m, Eq (m b)) => (a -> m b) -> a -> Bool
kleisliRightIdentity k a = (k >=> return) a == k a

-- | Associativity with @(>=>)@: @((k >=> h) >=> g) a = (k >=> (h >=> g)) a@.
kleisliAssociativity :: (Monad m, Eq (m d)) => (a -> m b) -> (b -> m c) -> (c -> m d) -> a -> Bool
kleisliAssociativity k h g a = ((k >=> h) >=> g) a == (k >=> (h >=> g)) a

-- | The laws of this module, with the name each one prints.  Continuations are
-- QuickCheck-generated functions.
laws :: [(String, Property)]
laws =
  [ ("left identity · Maybe", property ((\a k -> leftIdentity a (applyFun k)) :: Int -> Fun Int (Maybe Integer) -> Bool))
  , ("right identity · Maybe", property (rightIdentity :: Maybe Int -> Bool))
  , ("associativity · Maybe", property ((\m k h -> associativity m (applyFun k) (applyFun h)) :: Maybe Int -> Fun Int (Maybe Bool) -> Fun Bool (Maybe Integer) -> Bool))
  , ("Kleisli left identity · Maybe", property ((\a k -> kleisliLeftIdentity (applyFun k) a) :: Int -> Fun Int (Maybe Integer) -> Bool))
  , ("Kleisli right identity · Maybe", property ((\a k -> kleisliRightIdentity (applyFun k) a) :: Int -> Fun Int (Maybe Integer) -> Bool))
  , ("Kleisli associativity · Maybe", property ((\a k h g -> kleisliAssociativity (applyFun k) (applyFun h) (applyFun g) a) :: Int -> Fun Int (Maybe Bool) -> Fun Bool (Maybe Char) -> Fun Char (Maybe Integer) -> Bool))
  , ("left identity · Either String", property ((\a k -> leftIdentity a (applyFun k)) :: Int -> Fun Int (Either String Integer) -> Bool))
  , ("right identity · Either String", property (rightIdentity :: Either String Int -> Bool))
  , ("associativity · Either String", property ((\m k h -> associativity m (applyFun k) (applyFun h)) :: Either String Int -> Fun Int (Either String Bool) -> Fun Bool (Either String Integer) -> Bool))
  , ("Kleisli left identity · Either String", property ((\a k -> kleisliLeftIdentity (applyFun k) a) :: Int -> Fun Int (Either String Integer) -> Bool))
  , ("Kleisli right identity · Either String", property ((\a k -> kleisliRightIdentity (applyFun k) a) :: Int -> Fun Int (Either String Integer) -> Bool))
  , ("Kleisli associativity · Either String", property ((\a k h g -> kleisliAssociativity (applyFun k) (applyFun h) (applyFun g) a) :: Int -> Fun Int (Either String Bool) -> Fun Bool (Either String Char) -> Fun Char (Either String Integer) -> Bool))
  , ("left identity · []", property ((\a k -> leftIdentity a (applyFun k)) :: Int -> Fun Int [Integer] -> Bool))
  , ("right identity · []", property (rightIdentity :: [Int] -> Bool))
  , ("associativity · []", property ((\m k h -> associativity m (applyFun k) (applyFun h)) :: [Int] -> Fun Int [Bool] -> Fun Bool [Integer] -> Bool))
  , ("Kleisli left identity · []", property ((\a k -> kleisliLeftIdentity (applyFun k) a) :: Int -> Fun Int [Integer] -> Bool))
  , ("Kleisli right identity · []", property ((\a k -> kleisliRightIdentity (applyFun k) a) :: Int -> Fun Int [Integer] -> Bool))
  , ("Kleisli associativity · []", property ((\a k h g -> kleisliAssociativity (applyFun k) (applyFun h) (applyFun g) a) :: Int -> Fun Int [Bool] -> Fun Bool [Char] -> Fun Char [Integer] -> Bool))
  ]
