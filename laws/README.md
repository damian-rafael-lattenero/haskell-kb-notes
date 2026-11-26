# canon-laws — the Canon made executable

Every law of the Canon is a QuickCheck property here; `cabal test` is the oracle.

## Run

    cd laws && cabal test        # first run downloads Hackage and builds QuickCheck
    cabal test 2>&1 | grep FAIL  # only the red laws

GHC 9.12.2 and cabal 3.16 (ghcup). `cabal.project` pins the Hackage index state, so the build
reproduces. No test framework: `test/Main.hs` runs each property with `quickCheckWithResult`,
prints one line per law and exits 1 if any law fails or takes more than 60 s.

| Module (`test/Canon/`) | Note (`concepts/`) | Laws |
|---|---|---|
| `Currying.hs` | `currying` | `curry`/`uncurry` round-trips, pointwise |
| `Composition.hs` | `composition` | `id` left/right, associativity, pointwise |
| `MaybeEither.hs` | `maybe-either` | Monad laws over `Maybe`, `Either String` |
| `RecursionFolds.hs` | `recursion-folds` | `foldr (:) [] = id`, fusion |
| `Functor.hs` | `functor` | identity, composition |
| `Applicative.hs` | `applicative` | identity, homomorphism, interchange, composition, `fmap` |
| `Monad.hs` | `monad` | Monad laws, bind and Kleisli forms |
| `SemigroupMonoid.hs` | `semigroup-monoid` | associativity, `mempty` both sides, `mappend = <>` |
| `FoldableTraversable.hs` | `foldable-traversable` | Traversable identity, composition; `foldMap` through `traverse` |
| `FreeMonad.hs` | `free-monad-tagless-final` | Monad laws over `src/Canon/Free.hs` |

## Rules
- A note states a law only if it is green here: a red test means the note is wrong, not the compiler.
- Each law is a named property: a polymorphic equation plus the concrete types it is checked at.
- Laws between functions are checked pointwise, at generated arguments — never by comparing functions.
- The list applicative multiplies results (`k^n` over `n` elements): never pair `[]` with a bigger structure.
