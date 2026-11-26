# Parametricity — `parametricity`

> **Denotes.** A function whose type quantifies a variable universally behaves the same for every type put in its place, so its type alone proves things about it.

**Tier:** 2 · **Book ficha:** `B19` · **Law runs:** — (no executable law: a free theorem is about every possible implementation of a type, and a property runs only one)

## The problem it solves

Two functions with the same signature can behave completely differently — as long as the
signature mentions concrete types. When a variable is universally quantified, the
implementation has nothing to hold on to but the shape of the type.

wiwinwlh calls universal quantification "the primary mechanism of encoding polymorphism in Haskell" (line 8267).

Such functions "operate the same way for a set of types and whose function behavior is entirely determined *only* by the behavior of all types in this span" (wiwinwlh, lines 8269-8271).

That is what lets a reader know what a function does from its signature, and lets the
Typeclassopedia say that "a given type has at most one valid instance of `Functor`" (line 167).

## In Haskell

```haskell
id :: forall a. a -> a
id :: a -> a                     -- the same type
id x = x                         -- wiwinwlh, lines 8283-8298

fmap :: Functor f => (a -> b) -> f a -> f b     -- wiwinwlh, line 8305
```

Quantifiers are normally left out of type signatures: free type variables are universally quantified (wiwinwlh,
lines 8278-8280).

## Laws

The theorems that a type gives for free are called *free theorems*: "properties that hold for any well-typed inhabitant of a universally quantified signature" (wiwinwlh, lines 8301-8302).

- `id :: forall a. a -> a` has one implementation only (wiwinwlh, lines 8292-8299).
- `fmap f . fmap g = fmap (f . g)` — "every implementation of functor *can only ever have the property* that composition of maps of functions is the same as maps of the functions composed together" (wiwinwlh, lines 8308-8310).
- `eta . traverse f = traverse (eta . f)` for every applicative morphism `eta`, by parametricity
  (Typeclassopedia, lines 1551-1555).

None of these runs as a property. The second equation is checked only for four `Functor`
instances, in `../laws/test/Canon/Functor.hs`: that tests those instances, it does not prove
the theorem. The general result is **not covered by the mirrored manuals** — bibliography:
Wadler, *Theorems for free!*.

## The trap

A free theorem holds for the type as written, and stops holding when the implementation can
observe more than the type says. The Typeclassopedia: "any `Functor` instance satisfying the first law (`fmap id = id`) will automatically satisfy the second law as well" (line 171).

Its footnote adds that, with `seq` or `undefined` in play, it is possible to have an implementation which satisfies the first law but not the second (Typeclassopedia, line 171).

The smallest such observer is in the other manual: `undefined` "is able to stand in for any type" (wiwinwlh, lines 2722-2725). So parametricity is a theorem about well-behaved code, not a
guarantee the compiler enforces.

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Does a type variable mean the same behaviour for every type, or can the code inspect the type
  it was given?
- Are constrained and unconstrained generics told apart in the signature?
- Can an implementation compare or branch on the type it is instantiated with?
- Can evaluation of a value be forced from a place the type does not show?

## Sources

- wiwinwlh, «Quantification», «Universal Quantification» and «Free Theorems» — `../../official/wiwinwlh/tutorial.md` (lines 8239-8314); «Bottoms» (lines 2712-2727)
- Typeclassopedia, § Functor → Laws and § Traversable → Laws — `../../official/typeclassopedia/typeclassopedia.md` (lines 167-171 and 1551-1555)
