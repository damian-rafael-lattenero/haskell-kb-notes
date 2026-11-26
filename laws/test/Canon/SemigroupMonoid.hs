-- | Laws of 'Semigroup' and 'Monoid'.
--
-- Concept: /Semigroup and Monoid/ (see @concepts/semigroup-monoid.md@).  The
-- equations are the ones the Typeclassopedia lists
-- (@../official/typeclassopedia/typeclassopedia.md@, Semigroup, Laws and
-- Monoid, Laws): combining is associative, @mempty@ is neutral on both sides,
-- and the @Monoid@ method @mappend@ is the same operation as @(<>)@.
module Canon.SemigroupMonoid
  ( laws
  ) where

import Data.Monoid (Product, Sum)
import Test.QuickCheck (Property, property)

-- | Associativity: @(x <> y) <> z = x <> (y <> z)@.
associativity :: (Semigroup a, Eq a) => a -> a -> a -> Bool
associativity x y z = (x <> y) <> z == x <> (y <> z)

-- | The two classes agree: @mappend x y = x <> y@.
mappendIsSemigroup :: (Monoid a, Eq a) => a -> a -> Bool
mappendIsSemigroup x y = mappend x y == x <> y

-- | Left identity: @mempty <> x = x@.
leftIdentity :: (Monoid a, Eq a) => a -> Bool
leftIdentity x = mempty <> x == x

-- | Right identity: @x <> mempty = x@.
rightIdentity :: (Monoid a, Eq a) => a -> Bool
rightIdentity x = x <> mempty == x

-- | The laws of this module, with the name each one prints.
laws :: [(String, Property)]
laws =
  [ ("associativity · Sum Integer", property (associativity :: Sum Integer -> Sum Integer -> Sum Integer -> Bool))
  , ("mappend = <> · Sum Integer", property (mappendIsSemigroup :: Sum Integer -> Sum Integer -> Bool))
  , ("left identity · Sum Integer", property (leftIdentity :: Sum Integer -> Bool))
  , ("right identity · Sum Integer", property (rightIdentity :: Sum Integer -> Bool))
  , ("associativity · Product Integer", property (associativity :: Product Integer -> Product Integer -> Product Integer -> Bool))
  , ("mappend = <> · Product Integer", property (mappendIsSemigroup :: Product Integer -> Product Integer -> Bool))
  , ("left identity · Product Integer", property (leftIdentity :: Product Integer -> Bool))
  , ("right identity · Product Integer", property (rightIdentity :: Product Integer -> Bool))
  , ("associativity · []", property (associativity :: [Int] -> [Int] -> [Int] -> Bool))
  , ("mappend = <> · []", property (mappendIsSemigroup :: [Int] -> [Int] -> Bool))
  , ("left identity · []", property (leftIdentity :: [Int] -> Bool))
  , ("right identity · []", property (rightIdentity :: [Int] -> Bool))
  ]
