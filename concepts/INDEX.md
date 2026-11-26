# The Canon — index of the 25 concepts

Learning order: each row uses only what the rows above it introduced. **Tier** 1 = daily use in the
owner's repos, 2 = the language underneath, 3 = applied to his own code. **Ficha** is the book unit
(`agent-brain/docs/book/`). "Where to read" is a hint — the note cites the exact path.

## Tier 1 — functions, values, types, abstractions

| Id | Concept | Ficha | Where to read |
|---|---|---|---|
| `pure-function` | Pure function and referential transparency | B01 | LYAH «Introduction»; wiwinwlh `01-basics` |
| `immutable-data` | Immutable data | B02 | LYAH «Starting out»; `fp-kb/notes/okasaki-persistence-in-one-paragraph.md` |
| `first-class-functions` | First-class and higher-order functions | B03 | LYAH «Higher order functions» |
| `currying` | Currying and partial application | B04 | LYAH «Higher order functions» (Curried functions) |
| `composition` | Function composition | B05 | LYAH «Higher order functions» (Function application and composition) |
| `sum-product-types` | Sum and product types | B06 | LYAH «Making our own types and typeclasses» |
| `maybe-either` | `Maybe` and `Either` | B07 | LYAH «A fistful of monads»; wiwinwlh `09-errors` |
| `pattern-matching` | Pattern matching and exhaustiveness | B08 | LYAH «Syntax in functions» |
| `recursion-folds` | Recursion and folds | B09 | LYAH «Recursion»; «Higher order functions» (folds) |
| `type-classes` | Type classes | B10 | LYAH «Types and typeclasses»; Typeclassopedia §1 |
| `functor` | `Functor` | B11 | LYAH «Functors, applicative functors and monoids»; Typeclassopedia §2 |
| `applicative` | `Applicative` | B12 | same LYAH chapter; Typeclassopedia §3; wiwinwlh `08-applicatives` |
| `monad` | `Monad` | B13 | LYAH «A fistful of monads», «For a few monads more»; Typeclassopedia §4; wiwinwlh `02-monads` |
| `semigroup-monoid` | `Semigroup` and `Monoid` | B14 | same LYAH chapter; Typeclassopedia (Monoid) |

## Tier 2 — the language underneath

| Id | Concept | Ficha | Where to read |
|---|---|---|---|
| `foldable-traversable` | `Foldable` and `Traversable` | B15 | Typeclassopedia §5, §6 |
| `laziness` | Laziness | B16 | LYAH «Introduction», «Starting out»; wiwinwlh `05-laziness` |
| `newtype` | `newtype` | B17 | LYAH «For a few monads more»; «Making our own types and typeclasses» |
| `higher-kinded-types` | Higher-kinded types | B18 | Typeclassopedia (introduction, kinds) |
| `parametricity` | Parametricity | B19 | wiwinwlh `11-quantification`; bibliography: Wadler, *Theorems for free!* |
| `io-effects-edge` | `IO` and effects at the edge | B20 | LYAH «Input and output»; «A fistful of monads» |
| `total-functions` | Total functions | B21 | LYAH «Syntax in functions»; wiwinwlh `09-errors` (partial functions) |
| `laws-as-properties` | Laws as properties (QuickCheck) | B22 | Typeclassopedia (the laws); bibliography: Claessen & Hughes, *QuickCheck* |

## Tier 3 — applied to the owner's code

| Id | Concept | Ficha | Where to read |
|---|---|---|---|
| `free-monad-tagless-final` | Free monad and tagless final | B23 | wiwinwlh `10-advanced-monads`, `03-monad-transformers`; `fp-kb/notes/kap-abstractions.md` |
| `streaming-backpressure` | Streaming and backpressure | B24 | Bibliography: pipes, conduit; `fp-kb/notes/concurrency-reactive.md` |
| `denotational-design` | Denotational design | B25 | `fp-kb/notes/denotational-ladder.md`; bibliography: Elliott, *Denotational Design* |

File names: `<id>.md` under `concepts/` (for example `concepts/monad.md`).
