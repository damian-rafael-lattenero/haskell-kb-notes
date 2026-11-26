# Semigroup and Monoid — `semigroup-monoid`

> **Denotes.** A way of combining values in which grouping does not matter, together with a value that changes nothing when combined.

**Tier:** 1 · **Book ficha:** `B14` · **Law runs:** `../laws/test/Canon/SemigroupMonoid.hs`

## The problem it solves

Summing prices, multiplying factors, concatenating logs and AND-ing flags are four pieces of
code that differ only in what gets combined and what the empty value is. Written separately, each one
re-decides the same two things, and every fold over a data structure needs its own version.
A monoid names those two things once, so one fold serves every case: `foldMap g = mconcat . map g`
works for any combining function (Typeclassopedia, § Foldable, line 1325).

## In Haskell

```haskell
class Semigroup a where          -- Typeclassopedia, lines 963-964
  (<>) :: a -> a -> a

class Monoid a where             -- Typeclassopedia, lines 1001-1006
  mempty  :: a
  mappend :: a -> a -> a
  mconcat :: [a] -> a

instance Monoid [a] where        -- LYAH, lines 1550-1552
    mempty = []
    (<>) = (++)
```

`Sum` and `Product` are `newtype` wrappers that give the numbers their two monoids
(Typeclassopedia, lines 1040-1047). LYAH writes the class with `(<>)` where the
Typeclassopedia writes `mappend` (LYAH, lines 1498-1500); the last law below is what ties them.

## Laws

All four are green over `Sum Integer`, `Product Integer` and `[]`:

- `mempty <> x = x` — left identity
- `x <> mempty = x` — right identity
- `(x <> y) <> z = x <> (y <> z)` — associativity; the only law of `Semigroup`
- `x `mappend` y = x <> y` — the two classes name one operation

(Typeclassopedia, § Semigroup → Laws, lines 985-988; § Monoid → Laws, lines 1029-1031; the
last one, line 1021.)

## The trap

The name suggests appending lists, but the operation can be anything associative. The
Typeclassopedia calls the methods "rather unfortunately named" (line 1017) and adds that this is
"misleading since many monoids have little to do with appending" (line 1019).

Smallest example, from the same section: `getSum (mconcat . map Sum $ [1..5])` is `15` — the
operation that the manual calls an append adds (lines 1043-1046).

The other half of the trap: "`*` is associative, and so is `++`, but `-`, for example, is not"
(LYAH, line 1486).

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Is there ONE interface "empty + combine", or only separate accumulators per case?
- Do the three equations appear as a stated contract, and are they executable as tests?
- Can several monoids coexist on one underlying type without a wrapper type?
- Does a general fold (`foldMap`) exist that takes the monoid as its only policy?

## Sources

- LYAH, «Functors, applicative functors and monoids» — `../../official/lyah/source_md/functors-applicative-functors-and-monoids.md` (§ Monoids, lines 1432-1500; § Lists are monoids, 1543-1556; § `Product` and `Sum`, 1602-1625)
- Typeclassopedia, § Semigroup and § Monoid — `../../official/typeclassopedia/typeclassopedia.md` (lines 947-1080)
