-- | Laws of function composition.
--
-- Concept: /composition/ (see @concepts/composition.md@).  Composition is the
-- identity on both sides and associative.  Functions cannot be compared for
-- equality, so every law is checked pointwise: at every argument both sides
-- must agree.
module Canon.Composition
  ( laws
  ) where

import Test.QuickCheck (Fun, Property, applyFun, property)

-- | Left identity: @(id . f) x = f x@.
leftIdentity :: Fun Int Integer -> Int -> Bool
leftIdentity f x = (id . applyFun f) x == applyFun f x

-- | Right identity: @(f . id) x = f x@.
rightIdentity :: Fun Int Integer -> Int -> Bool
rightIdentity f x = (applyFun f . id) x == applyFun f x

-- | Associativity: @((f . g) . h) x = (f . (g . h)) x@.
associativity :: Fun Bool Integer -> Fun Int Bool -> Fun String Int -> String -> Bool
associativity f g h x =
  ((applyFun f . applyFun g) . applyFun h) x
    == (applyFun f . (applyFun g . applyFun h)) x

-- | The laws of this module, with the name each one prints.
laws :: [(String, Property)]
laws =
  [ ("left identity, pointwise", property leftIdentity)
  , ("right identity, pointwise", property rightIdentity)
  , ("associativity, pointwise", property associativity)
  ]
