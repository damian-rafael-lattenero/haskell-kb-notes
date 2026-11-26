# Laws as properties — `laws-as-properties`

> **Denotes.** A law of an abstraction written as a property that a machine checks on random inputs, so that being lawful is a fact and not a hope.

**Tier:** 2 · **Book ficha:** `B22` · **Law runs:** `../laws/README.md`

## The problem it solves

A type class checks shapes, not behaviour. "Just because something is made an instance of the `Monad` type class doesn't mean that it's a monad, it just means that it was made an instance of a type class" (LYAH, lines 1155-1156).

For a type to truly be a monad the monad laws must hold, and the compiler cannot check them itself (LYAH, line 1161), so their author has to
check them by hand (line 1162).

The Typeclassopedia shows the hole: an instance that typechecks and "violates the functor laws"
(lines 155-163). A property turns that manual check into one command.

## In Haskell

```haskell
quickCheck :: Testable prop => prop -> IO ()          -- wiwinwlh, line 9151
(==>) :: Testable prop => Bool -> prop -> Property    -- wiwinwlh, line 9152
```

QuickCheck is "a framework for generating large random tests for arbitrary functions automatically based on the types of their arguments" (wiwinwlh, lines 9146-9148).

It belongs to a tradition of programs "built around strong equational laws which guarantee strong invariants about program behavior under composition" (wiwinwlh, lines 9138-9140).

In this Canon a law is a `Bool`-valued function plus the types it is checked at; this one is in
`../laws/test/Canon/Monad.hs`:

```haskell
leftIdentity a k = (return a >>= k) == k a
```

## Laws

Every law of the Canon is one line of `cabal test`. By family, all green (`../laws/README.md`):

- Functor — `fmap id = id` · `fmap (g . h) = fmap g . fmap h`
- Applicative — `pure id <*> v = v` · `pure f <*> pure x = pure (f x)` · `u <*> pure y = pure ($ y) <*> u`
  · `u <*> (v <*> w) = pure (.) <*> u <*> v <*> w` · `fmap g x = pure g <*> x`
- Monad — `return a >>= k = k a` · `m >>= return = m` · `m >>= (\x -> k x >>= h) = (m >>= k) >>= h`
  · `return >=> g = g` · `g >=> return = g` · `(g >=> h) >=> k = g >=> (h >=> k)`
- Semigroup and Monoid — `(x <> y) <> z = x <> (y <> z)` · `mempty <> x = x` · `x <> mempty = x`
- Traversable — `traverse Identity = Identity` · `traverse (Compose . fmap g . f) = Compose . fmap (traverse g) . traverse f`
- Folds — `foldr (:) [] = id` · `foldr f z . map g = foldr (f . g) z`
- Composition — `id . f = f` · `f . id = f` · `(f . g) . h = f . (g . h)`
- Currying — `curry (uncurry f) = f` · `uncurry (curry g) = g`

The class equations are quoted from the Typeclassopedia (§ Functor → Laws, lines 147-148;
§ Applicative → Laws, lines 234-271; § Monad → Laws, lines 598-610; § Semigroup and § Monoid →
Laws, lines 988 and 1029-1031; § Traversable → Laws, lines 1546-1547). The equations on folds,
composition and currying are the ones `laws/` runs (`RecursionFolds.hs`, `Composition.hs`,
`Currying.hs`); their manuals are cited by the notes of those concepts.

Three limits of the form, each from `../laws/README.md` and its runner:

- Laws between functions run pointwise, at generated arguments — never by comparing functions.
- Each law runs on 100 generated cases of size at most 50: a green run is evidence, not a proof.
- A law that needs more than 60 s fails with `TIMEOUT` instead of hanging.

The paper behind the tool is **not covered by the mirrored manuals** — bibliography: Claessen &
Hughes, *QuickCheck: a lightweight tool for random testing of Haskell programs* (ICSE 1998).

## The trap

The belief that it typechecks, so it is lawful. The manual's own counterexample typechecks:

```haskell
fmap _ [] = []                                      -- Typeclassopedia, lines 159-162
fmap g (x:xs) = g x : g x : fmap g xs
```

Evaluating that definition, `fmap id [1]` is `[1,1]`: the identity law fails.

The second trap is the shape of the check. `fmap id = id` cannot run as written, because
functions are not comparable; it runs pointwise, `fmap id x == x` for generated `x`
(`../laws/test/Canon/Functor.hs`). A law that is only ever tested on hand-picked values has
not been tested.

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Do interfaces state their laws next to their signatures?
- Are the laws runnable, with values generated from the types?
- Can two behaviours be compared over random inputs without comparing functions?
- Is there one command that is the single oracle for an abstraction being lawful?

## Sources

- LYAH, «A fistful of monads», § Monad laws — `../../official/lyah/source_md/a-fistful-of-monads.md` (lines 1150-1163)
- Typeclassopedia, the Laws subsections of Functor, Applicative, Monad, Semigroup, Monoid and Traversable — `../../official/typeclassopedia/typeclassopedia.md` (lines 142-171, 227-271, 593-611, 983-989, 1023-1032 and 1542-1555)
- wiwinwlh, «Testing» and «QuickCheck» — `../../official/wiwinwlh/tutorial.md` (lines 9126-9152)
