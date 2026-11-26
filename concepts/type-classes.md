# Type classes — `type-classes`

> **Denotes.** A named set of operations that many unrelated types can each provide in their own way, so that a function states what it needs instead of which type it takes.

**Tier:** 1 · **Book ficha:** `B10` · **Law runs:** — (no executable law: a class carries no law of its own — its laws belong to each class, in `Functor.hs`, `Applicative.hs` and `Monad.hs`)

## The problem it solves

Without it, a function that only needs to compare two values must name one concrete type, and each type repeats the comparison with its own name.
The constraint lets the function say what it needs: "the equality function takes any two values that are of the same type and returns a `Bool`. The type of those two values must be a member of the `Eq` class" (LYAH, «Typeclasses 101»).
"A typeclass is a sort of interface that defines some behavior. If a type is a part of a typeclass, that means that it supports and implements the behavior the typeclass describes" (same section).

## In Haskell

Everything before `=>` is a **class constraint**:

```haskell
(==)         :: (Eq a) => a -> a -> Bool
read         :: (Read a) => String -> a
fromIntegral :: (Num b, Integral a) => a -> b

class Functor f => Applicative f where   -- a superclass: every Applicative is also a Functor
  pure  :: a -> f a
  (<*>) :: f (a -> b) -> f a -> f b
```

"To be a member of `Ord`, a type must first have membership in the prestigious and exclusive `Eq` club" (LYAH). In the Typeclassopedia's diagram, "solid arrows point from the general to the specific; that is, if there is an arrow from `Foo` to `Bar` it means that every `Bar` is (or should be, or can be made into) a `Foo`".

## Laws

No law of its own in the manuals: the laws belong to each class. What the manuals state about classes:

- "If there's an `Eq` class constraint for a type variable in a function, it uses `==` or `/=` somewhere inside its definition" (LYAH).
- A constraint of several classes is written with commas: `(Num b, Integral a) => a -> b` (LYAH).
- The laws of a class are not checked: "They aren't enforced by Haskell automatically, so you have to test them out yourself" (LYAH, «Functors redux»); "It can't check if the monad laws hold for a type" (LYAH, «Monad laws»).

## The trap

"A lot of people coming from OOP get confused by typeclasses because they think they are like classes in object-oriented languages. Well, they're not" (LYAH). The requirement travels in the *function's* signature, not in the type: `(==) :: (Eq a) => a -> a -> Bool` works on any type that provides `==`.
Second trap: a constraint does not choose a type. `read "4"` fails with "Ambiguous type variable `a' in the constraint: `Read a'" until an annotation says which: `read "5" :: Int` is `5`, `read "5" :: Float` is `5.0` (LYAH).

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether a function can state the operations it needs for an unknown type, instead of naming a concrete type.
- Whether a type can be given an implementation of an abstraction it was not declared with, including types from other libraries.
- Whether one abstraction can require another, forming a hierarchy from general to specific.
- Whether implementations are resolved at compile time.
- Where the laws of an implementation are written, when the compiler cannot check them.

## Sources

- LYAH, «Types and Typeclasses» — `../../official/lyah/source_md/types-and-typeclasses.md` («Typeclasses 101»)
- LYAH, «Functors, applicative functors and monoids» — `../../official/lyah/source_md/functors-applicative-functors-and-monoids.md` («Functors redux»: the laws are not enforced)
- LYAH, «A fistful of monads» — `../../official/lyah/source_md/a-fistful-of-monads.md` («Monad laws»: the compiler cannot check them)
- Typeclassopedia, «Introduction» and «Applicative» — `../../official/typeclassopedia/typeclassopedia.md`
- How constraints are resolved: not covered by the mirrored manuals — bibliography: Wadler & Blott, *How to make ad-hoc polymorphism less ad hoc* (POPL 1989).
