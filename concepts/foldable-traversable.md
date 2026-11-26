# Foldable and Traversable — `foldable-traversable`

> **Denotes.** A structure that can be walked from left to right: `Foldable` collects its elements into one value, `Traversable` also carries an effect at each element and keeps the shape.

**Tier:** 2 · **Book ficha:** `B15` · **Law runs:** `../laws/test/Canon/FoldableTraversable.hs`

## The problem it solves

A fold written for lists does not work on trees, so each structure gets its own `foldr`,
`length`, `elem` and `sum`. The Typeclassopedia shows the cost: `foldMap g = mconcat . map g`
for lists, and a three-clause version for `Tree` (lines 1324-1333). With `Foldable` one method
— `foldMap` or `foldr` — provides all the others (lines 1305-1309). `Traversable` generalises
`mapM`: the same walk, but each element may fail, or be read from IO, or produce many results,
and the effect stays outside the structure.

## In Haskell

```haskell
class Foldable t where                                  -- Typeclassopedia, lines 1286-1295
  fold    :: Monoid m => t m -> m
  foldMap :: Monoid m => (a -> m) -> t a -> m
  foldr   :: (a -> b -> b) -> b -> t a -> b
  toList  :: t a -> [a]

class (Functor t, Foldable t) => Traversable t where    -- Typeclassopedia, lines 1446-1448
  traverse  :: Applicative f => (a -> f b) -> t a -> f (t b)
  sequenceA :: Applicative f => t (f a) -> f (t a)
```

## Laws

Green in `../laws/test/Canon/FoldableTraversable.hs`, over `[]`, `Maybe` and `Either String`:

- `traverse Identity x = Identity x` — a traversal with no effect does nothing
- `traverse (Compose . fmap g . f) x = Compose (fmap (traverse g) (traverse f x))` — two traversals are one
- `foldMap f x = foldMap id (runIdentity (traverse (Identity . f) x))` — folding is traversing to write

The first two are the Typeclassopedia's (§ Traversable → Laws, lines 1546-1547). The third is
**not covered by the mirrored manuals** — bibliography: McBride & Paterson, *Applicative
programming with effects*; Gibbons & Oliveira, *The Essence of the Iterator Pattern* (both
named by the Typeclassopedia as the origin of the classes, lines 1427 and 1559).
`Foldable` has no laws subsection in the mirror: the Typeclassopedia only says that every use
of it can be expressed through `toList` (line 1421). A fourth Traversable law, naturality
(lines 1551-1555), has no property in `laws/`, so this note does not state it.

## The trap

`Foldable` sees the elements, not the structure. `length (2,3)` is `1` (Typeclassopedia,
line 1436) and the depth of a tree cannot be computed with it (line 1423). Smallest case is
the pair: its only element is the second component, so `foldMap f (s, x) = f x`.
A second trap belongs to the laws, not the class: traversing a list of `n` elements with the
list applicative gives the product of the branch counts, `k^n` results, and never finishes —
`laws/` never pairs `[]` with a bigger structure (`../laws/README.md`).

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Is there one fold per structure, or one `foldMap` that takes a monoid?
- Is there a walk that keeps the shape and lifts an effect out of every element?
- Can the same function run with "at most one result", "many results" and "an effect" effects?
- Does folding a pair silently drop a component, and is that documented?

## Sources

- Typeclassopedia, § Foldable and § Traversable — `../../official/typeclassopedia/typeclassopedia.md` (lines 1274-1437 and 1438-1568)
- wiwinwlh, «Foldable / Traversable» — `../../official/wiwinwlh/tutorial.md` (lines 6942-7040)
