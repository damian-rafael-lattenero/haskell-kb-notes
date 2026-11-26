# Recursion and folds — `recursion-folds`

> **Denotes.** A function over a recursive structure is defined by its cases — an edge case, and a step that combines one piece with the result for the rest; a fold is that recursion written once, parametrized by the combining function and the starting value.

**Tier:** 1 · **Book ficha:** `B09` · **Law runs:** `../laws/test/Canon/RecursionFolds.hs`

## The problem it solves

In a language with no loop, a traversal has to be declared, not commanded: "you do computations in Haskell by declaring what something *is* instead of declaring *how* you get it. That's why there are no while loops or for loops in Haskell" (LYAH, «Hello recursion!»).
Written by hand each time, the traversal repeats itself: "we'd have an edge case for the empty list. We'd introduce the `x:xs` pattern and then we'd do some action that involves a single element and the rest of the list" (LYAH, «Only folds and horses»).
A fold "encapsulate[s]" that once, for every function that traverses a list.

## In Haskell

```haskell
sum' :: (Num a) => [a] -> a
sum' [] = 0                     -- the edge case
sum' (x:xs) = x + sum' xs       -- the step: one piece and the rest

foldr :: (a -> b -> b) -> b -> [a] -> b
foldr f acc []     = acc
foldr f acc (x:xs) = f x (foldr f acc xs)

foldl :: (a -> b -> a) -> a -> [b] -> a
foldl f acc []     = acc
foldl f acc (x:xs) = foldl f (f acc x) xs

sum' = foldl (+) 0              -- the same function, written as a fold
```

A fold "takes a binary function, a starting value (I like to call it the accumulator) and a list to fold up" (LYAH). In `foldl` the accumulator is the *first* argument of the function (`\acc x -> ...`); in `foldr` it is the *second* (`\x acc -> ...`).

## Laws

Stated with the arguments applied:

- `forall f z. foldr f z [] == z` — "if we call a fold on an empty list, the result will just be the starting value" (LYAH). The same for `foldl`.
- `forall f z x xs. foldr f z (x:xs) == f x (foldr f z xs)` and `forall f z x xs. foldl f z (x:xs) == foldl f (f z x) xs` — the definitions.
- `foldr f z [3,4,5,6] == f 3 (f 4 (f 5 (f 6 z)))` and `foldl g z [3,4,5,6] == g (g (g (g z 3) 4) 5) 6` — LYAH's unfolding of the two folds.
- Recursion written as a fold, with LYAH's own pairs: `sum' xs == foldl (+) 0 xs`, `map' f xs == foldr (\x acc -> f x : acc) [] xs`, `reverse' xs == foldl (\acc x -> x : acc) [] xs`, `filter' p xs == foldr (\x acc -> if p x then x : acc else acc) [] xs`.

Instances: lists — of `Bool`, and of `Maybe Bool`, `Either Bool Bool`, `[Bool]` and `(Bool, Bool)` where the combining function needs an order.

Fusion (a fold after a map is one fold) and the uniqueness of a fold (equal on `[]` and on `:` means equal everywhere) are not covered by the mirrored manuals — bibliography: Meijer, Fokkinga & Paterson, *Functional Programming with Bananas, Lenses, Envelopes and Barbed Wire* (1991); Bird, *Introduction to Functional Programming using Haskell*.

## The trap

Swapping the two arguments of the combining function when moving between the folds — their order is opposite:

```haskell
foldr (:) [] [3,2,1]         -- ==> [3,2,1]
foldl (flip (:)) [] [3,2,1]  -- ==> [1,2,3]: LYAH's `reverse'`
```

Second trap: a recursion without its edge case. "If we hadn't defined *F(0)* and *F(1)* non recursively, you'd never get a solution" (LYAH, «Hello recursion!»). Likewise `foldl1` and `foldr1` "cause runtime errors if called with empty lists" (LYAH, «Other folds»).

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether a traversal is declared by cases (empty, head and tail) or commanded with a loop.
- Whether recursion over a long structure is safe, or grows the call stack.
- Whether a fold is in the standard library, with a starting accumulator, and in which argument order.
- Whether a fold can stop early, and whether it can build its result by prepending.
- Whether the accumulator can be of any type, not only the element's.

## Sources

- LYAH, «Recursion» — `../../official/lyah/source_md/recursion.md` («Hello recursion!», «Maximum awesome», «Thinking recursively»)
- LYAH, «Higher order functions» — `../../official/lyah/source_md/higher-order-functions.md` («Only folds and horses», «Other folds»: the definitions)
- LYAH, «Functors, applicative functors and monoids» — `../../official/lyah/source_md/functors-applicative-functors-and-monoids.md` («Using monoids to fold data structures»: the signature of `foldr`)
- LYAH, «For a few monads more» — `../../official/lyah/source_md/for-a-few-monads-more.md` («foldM»: the signature of `foldl`)
- LYAH, «Syntax in functions» — `../../official/lyah/source_md/syntax-in-functions.md` («Pattern matching»: `sum'`, `length'`)
