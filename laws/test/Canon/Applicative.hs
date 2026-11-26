-- | Laws of 'Applicative'.
--
-- Concept: /Applicative/ (see @concepts/applicative.md@).  The five equations
-- are the ones the Typeclassopedia lists (@../official/typeclassopedia/typeclassopedia.md@,
-- Applicative, Laws): four that make @pure@ deserve its name, and one that
-- says how 'Applicative' relates to 'Functor'.
--
-- Each entry of 'laws' fixes the applicative with a type signature, because
-- the equations are polymorphic and the properties are not.
module Canon.Applicative
  ( laws
  ) where

import Data.Proxy (Proxy (..), asProxyTypeOf)
import Test.QuickCheck (Fun, Property, applyFun, property)

-- | Identity: @pure id <*> v = v@.
identity :: (Applicative f, Eq (f a)) => f a -> Bool
identity v = (pure id <*> v) == v

-- | Homomorphism: @pure f <*> pure x = pure (f x)@.  The 'Proxy' is needed
-- because nothing else in the arguments names the applicative.
homomorphism :: (Applicative f, Eq (f b)) => Proxy (f b) -> (a -> b) -> a -> Bool
homomorphism p f x = (pure f <*> pure x) == (pure (f x) `asProxyTypeOf` p)

-- | Interchange: @u <*> pure y = pure ($ y) <*> u@.
interchange :: (Applicative f, Eq (f b)) => f (a -> b) -> a -> Bool
interchange u y = (u <*> pure y) == (pure ($ y) <*> u)

-- | Composition: @pure (.) <*> u <*> v <*> w = u <*> (v <*> w)@.
composition :: (Applicative f, Eq (f c)) => f (b -> c) -> f (a -> b) -> f a -> Bool
composition u v w = (pure (.) <*> u <*> v <*> w) == (u <*> (v <*> w))

-- | Relation to 'Functor': @fmap g x = pure g <*> x@.
fmapAsApply :: (Applicative f, Eq (f b)) => (a -> b) -> f a -> Bool
fmapAsApply g x = fmap g x == (pure g <*> x)

-- | Interchange, with a QuickCheck-generated function in the context.
interchangeOn :: (Applicative f, Eq (f b)) => f (Fun a b) -> a -> Bool
interchangeOn u y = interchange (applyFun <$> u) y

-- | Composition, with QuickCheck-generated functions in the context.
compositionOn :: (Applicative f, Eq (f c)) => f (Fun b c) -> f (Fun a b) -> f a -> Bool
compositionOn u v w = composition (applyFun <$> u) (applyFun <$> v) w

-- | The laws of this module, with the name each one prints.
laws :: [(String, Property)]
laws =
  [ ("identity · Maybe", property (identity :: Maybe Int -> Bool))
  , ("homomorphism · Maybe", property ((\f x -> homomorphism (Proxy :: Proxy (Maybe Integer)) (applyFun f) x) :: Fun Int Integer -> Int -> Bool))
  , ("interchange · Maybe", property (interchangeOn :: Maybe (Fun Int Integer) -> Int -> Bool))
  , ("composition · Maybe", property (compositionOn :: Maybe (Fun Bool Integer) -> Maybe (Fun Int Bool) -> Maybe Int -> Bool))
  , ("fmap g x = pure g <*> x · Maybe", property ((\g x -> fmapAsApply (applyFun g) x) :: Fun Int Integer -> Maybe Int -> Bool))
  , ("identity · []", property (identity :: [Int] -> Bool))
  , ("homomorphism · []", property ((\f x -> homomorphism (Proxy :: Proxy [Integer]) (applyFun f) x) :: Fun Int Integer -> Int -> Bool))
  , ("interchange · []", property (interchangeOn :: [Fun Int Integer] -> Int -> Bool))
  , ("composition · []", property (compositionOn :: [Fun Bool Integer] -> [Fun Int Bool] -> [Int] -> Bool))
  , ("fmap g x = pure g <*> x · []", property ((\g x -> fmapAsApply (applyFun g) x) :: Fun Int Integer -> [Int] -> Bool))
  ]
