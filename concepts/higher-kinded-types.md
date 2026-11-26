# Higher-kinded types — `higher-kinded-types`

> **Denotes.** A type constructor that takes other type constructors, and not only concrete types, as its arguments.

**Tier:** 2 · **Book ficha:** `B18` · **Law runs:** — (no executable law: a kind is checked by the compiler, there is no value to test)

## The problem it solves

`fmap :: Functor f => (a -> b) -> f a -> f b` abstracts over every type constructor at once, and
the signature does not say what `f` is. The Typeclassopedia reads it so (line 79): "the `f a` and `f b` in the type signature for `fmap` tell us that `f` isn’t a concrete type like `Int`; it is a sort of *type function* which takes another type as a parameter".

Kinds make that precise: they are the types of types. Without them `Functor`, `Applicative`,
`Monad` and `Traversable` cannot be read, and a type such as `Free f a`, which takes a
constructor of constructors, cannot be written.

wiwinwlh: a kind system that supports this "allows datatypes to be constructed which take types and type constructor to other types" (lines 9722-9724).

## In Haskell

```haskell
Int    :: *                      -- wiwinwlh, lines 8670-8672
Maybe  :: * -> *
Either :: * -> * -> *

Free   :: (* -> *) -> * -> *     -- wiwinwlh, line 9742

class Functor f where                                  -- Typeclassopedia, lines 70-71
  fmap :: (a -> b) -> f a -> f b

class (Functor t, Foldable t) => Traversable t where    -- Typeclassopedia, lines 1446-1447
  traverse :: Applicative f => (a -> f b) -> t a -> f (t b)
```

A `*` means a concrete type: "values can only have types that are concrete types" (LYAH,
lines 1767-1768).

`* -> *` "means that the type constructor takes one concrete type and returns a concrete type"
(LYAH, line 1780).

The manual's tool is `:k`: `:k Maybe` answers `Maybe :: * -> *` and `:k Maybe Int` answers
`Maybe Int :: *` (LYAH, lines 1774-1785). Type constructors can also be partially applied, just
like functions — `Either String` takes one more type (line 1744).

## Laws

No law runs. The formation rules are the compiler's:

- A kind is the single kind `*` or an arrow `->` built from kinds (wiwinwlh, lines 8661-8667).
- Kind annotations "necessarily result in a kind" `*`, even when what stands to their left is
  higher-kinded (wiwinwlh, lines 9726-9727).

## The trap

`*` and `* -> *` are different worlds: `Maybe` is not a type of values, `Maybe Int` is (LYAH,
lines 1767-1768 and 1784-1785).

Classes ask for one world or the other. "Notice that we wrote `instance Monoid [a]` and not `instance Monoid []`, because `Monoid` requires a concrete type for an instance" (LYAH, line
1556); the Typeclassopedia, for its part, recalls that a `Functor` is a type of kind `* -> *`
(line 1571).

Having the right kind is necessary and not enough: "Give an example of a type of kind `* -> *` which cannot be made an instance of `Functor` (without using `undefined`)" (Typeclassopedia,
line 134).

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Can an interface abstract over a generic type constructor (a type function), or only over
  concrete types?
- Can type constructors be partially applied, like `Either String`?
- Is the kind of a type queryable, like `:k`?
- Can a kind arrow itself be an argument, like `(* -> *) -> * -> *`?

## Sources

- LYAH, «Making our own types and typeclasses», § Kinds and some type-foo — `../../official/lyah/source_md/making-our-own-types-and-typeclasses.md` (lines 1738-1785)
- Typeclassopedia, § Functor → Definition — `../../official/typeclassopedia/typeclassopedia.md` (lines 70-79, 134 and 1571)
- wiwinwlh, «Kind Signatures» and «Higher Kinded Types» — `../../official/wiwinwlh/tutorial.md` (lines 8658-8677 and 9717-9744)
