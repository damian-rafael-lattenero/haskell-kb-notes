# Functor — `functor`

> **Denotes.** A value wrapped in a context that can have a function applied to what it holds, giving the same kind of context around the new content.

**Tier:** 1 · **Book ficha:** `B11` · **Law runs:** `../laws/test/Canon/Functor.hs`

## The problem it solves

A function of type `a -> b` works on plain values. Applying it to what a `Maybe`, a list or a pair holds means opening that structure by hand, once per function and per structure.
The question LYAH asks: "when we have a function of type `a -> b` and some data type `f a`, how do we map that function over the data type to end up with `f b`?" (LYAH, «A fistful of monads»).
`Functor` answers it once: it "allows us to lift a 'normal' function to a function on computational contexts" (Typeclassopedia).

## In Haskell

```haskell
class Functor f where
  fmap :: (a -> b) -> f a -> f b

instance Functor Maybe where
  fmap f (Just x) = Just (f x)
  fmap f Nothing = Nothing
```

From the container view, `fmap` "applies a function to each element of a container, without altering the structure of the container"; from the context view, it "applies a function to a value without altering its context" (Typeclassopedia). Written `fmap :: (a -> b) -> (f a -> f b)`, it *lifts* a normal function into the "`f` world".
Instances the Typeclassopedia names: `[]`, `Maybe`, `Either e` (a failure that "can carry some extra information about the failure"), and `((,) e)`, "a container which holds an 'annotation' of type `e` along with the actual value".

## Laws

Stated with the arguments applied, as the Typeclassopedia and LYAH give them:

- `forall x. fmap id x == x` — "mapping the identity function over every item in a container has no effect".
- `forall g h x. fmap (g . h) x == fmap g (fmap h x)` — "mapping a composition of two functions over every item in a container is the same as first mapping one function, and then mapping the other".

Instances: `Maybe Bool`, `Either Bool Bool`, `[Bool]` and `(Bool, Bool)` (the pair functor `(,) Bool`).
Together "these laws ensure that `fmap g` does not change the *structure* of a container, only the elements". The Typeclassopedia also notes that an instance satisfying the first law satisfies the second, so "only the first law needs to be checked".

## The trap

Being an instance is not being a functor: the compiler accepts any `fmap` of the right type. The "evil" list instance:

```haskell
fmap g (x:xs) = g x : g x : fmap g xs   -- typechecks, duplicates every element
```

The Typeclassopedia calls it a 'valid' instance: "(it typechecks), but it violates the functor laws" — and `fmap id [True]` gives `[True,True]`. LYAH says of a similar instance: "Even though it's part of the `Functor` typeclass, it doesn't obey the functor laws and is therefore not a functor".

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether one mapping operation serves every type that holds values, instead of one per type.
- Whether a function can be lifted over a type without opening it.
- Whether implementations are expected to obey laws the compiler does not check.
- Whether a type that constrains its elements can take part (the Typeclassopedia's `Set`).
- Whether a function inside the context can be applied too — the step to `applicative`.

## Sources

- LYAH, «Functors, applicative functors and monoids» — `../../official/lyah/source_md/functors-applicative-functors-and-monoids.md` («Functors redux»: the class and the two laws)
- LYAH, «A fistful of monads» — `../../official/lyah/source_md/a-fistful-of-monads.md` (opening of the chapter: the question `fmap` answers)
- Typeclassopedia, «Functor» — `../../official/typeclassopedia/typeclassopedia.md` («Definition», «Instances», «Laws», «Intuition»)
