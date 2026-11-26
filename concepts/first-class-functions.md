# First-class and higher-order functions — `first-class-functions`

> **Denotes.** A function is a value like any other: it can be passed as an argument, returned as a result and named, with no special construct to allow it.

**Tier:** 1 · **Book ficha:** `B03` · **Law runs:** — (no executable law: the concept is a capability of the language, not an equation; what it enables is tested in `Currying.hs` and `Composition.hs`)

## The problem it solves

Without functions as values, every common pattern gets its own loop: walking a list to transform it, to filter it or to join it with another is re-implemented each time, and the traversal is fused with the specific work.
"Functional programming uses higher order functions to abstract away common patterns, like examining two lists in pairs and doing something with those pairs or getting a set of solutions and eliminating the ones you don't need" (LYAH, «Higher order functions»).
"A single higher order function can be used for a multitude of different tasks if it's general enough" (same chapter).

## In Haskell

```haskell
applyTwice :: (a -> a) -> a -> a        -- takes a function, returns a value
applyTwice f x = f (f x)

zipWith' :: (a -> b -> c) -> [a] -> [b] -> [c]
zipWith' _ [] _ = []
zipWith' _ _ [] = []
zipWith' f (x:xs) (y:ys) = f x y : zipWith' f xs ys

flip' :: (a -> b -> c) -> b -> a -> c   -- takes a function, returns a function
flip' f y x = f x y
```

A function that is used once is written in place as a lambda: "Lambdas are expressions, that's why we can just pass them like that" (LYAH, «Lambdas»).

```haskell
numLongChains :: Int
numLongChains = length (filter (\xs -> length xs > 15) (map chain [1..100]))
```

## Laws

No law of its own: a function passed as an argument keeps the equations of its definition. The identities the manual states are definitional:

- `applyTwice f x == f (f x)` (LYAH, «Some higher-orderism is in order»)
- `flip' f y x == f x y` (same section), which the manual rewrites as `flip' f = \x y -> f y x`, "the same as writing `flip' f x y = f y x`" (LYAH, «Lambdas»)

## The trap

Leaving out the parentheses around a function *parameter*. "`->` is naturally right-associative", so they change the meaning of the type:

```haskell
applyTwice :: (a -> a) -> a -> a   -- a function, then a value
applyTwice :: a -> a -> a -> a     -- the same type without them: three values, no function
```

LYAH: "here, they're mandatory". Second trap the manual names: a lambda where partial application suffices — `map (+3) [1,6,3,2]` and `map (\x -> x + 3) [1,6,3,2]` "are equivalent".

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether a function can be returned and stored without wrapping it in an interface or a dedicated construct.
- Whether the type of a function is written with the same arrow as any other value, or lives in a separate hierarchy.
- Whether a function used once is written in place (a lambda) or needs a named declaration.
- Whether partial application is automatic, or must be emulated with a lambda (see `currying`).

## Sources

- LYAH, «Higher order functions» — `../../official/lyah/source_md/higher-order-functions.md` («Some higher-orderism is in order», «Maps and filters», «Lambdas»)
- wiwinwlh, «Basics» — `../../official/wiwinwlh/tutorial.md` («Functions»: "Functions may call themselves or other functions as arguments; a feature known as *higher-order functions*")
