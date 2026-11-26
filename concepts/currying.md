# Currying and partial application — `currying`

> **Denotes.** A function of several arguments is a function of one argument that returns a function of the remaining ones, so giving it fewer arguments yields a function.

**Tier:** 1 · **Book ficha:** `B04` · **Law runs:** `../laws/test/Canon/Currying.hs`

## The problem it solves

A function that insists on all its arguments at once cannot be handed to a higher-order function that supplies one, nor be fixed in advance for a particular case; each such use needs a new named wrapper.
"Using partial application (calling functions with too few parameters, if you will) is a neat way to create functions on the fly so we can pass them to another function or to seed them with some data" (LYAH, «Curried functions»).
"If our function requires us to pass it a function that takes only one parameter, we can just partially apply a function to the point where it takes only one parameter and then pass it" (LYAH, «Some higher-orderism is in order»).

## In Haskell

```haskell
max :: (Ord a) => a -> a -> a            -- "That can also be written as" a -> (a -> a)
multThree :: (Num a) => a -> a -> a -> a -- "could also be written as" a -> (a -> (a -> a))
compareWithHundred :: (Num a, Ord a) => a -> Ordering
compareWithHundred = compare 100         -- partial application: no lambda, no `x`

divideByTen :: (Floating a) => a -> a
divideByTen = (/10)                      -- a section: an infix function applied on one side

curry :: ((a, b) -> c) -> a -> b -> c     -- wiwinwlh
uncurry :: (a -> b -> c) -> (a, b) -> c
```

"Every function in Haskell officially only takes one parameter" (LYAH). In other languages a function has an *arity*; here arguments are applied "until the function is *saturated*" (wiwinwlh, «Currying»).

## Laws

Each equation between functions is stated with its arguments applied:

- `f x y == (f x) y` — one argument at a time; "`max 4 5`" and "`(max 4) 5`" are equivalent (LYAH).
- `addThree x y z == (\x -> \y -> \z -> x + y + z) x y z` — "these two are equivalent" (LYAH, «Lambdas»).
- `forall f x y. curry (uncurry f) x y == f x y`
- `forall g p. uncurry (curry g) p == g p`

Instances: the arguments `x`, `y` and the pair `p` are taken in `Maybe Bool`, `Either Bool Bool`, `[Bool]` and `(Bool, Bool)` (the last as the pair functor `(,) Bool`, where `uncurry` lives).

## The trap

"The only special thing about sections is using `-`": `(-4)` is the number minus four, not the function that subtracts four.

```haskell
(-4) 2          -- rejected by the type checker: a number applied to an argument
(subtract 4) 2  -- ==> -2: the section that subtracts
```

LYAH: "partially apply the `subtract` function like so: `(subtract 4)`". Plain partial application fixes the leading arguments (`compare 100`); a section "only suppl[ies] a parameter on one side", and `flip` swaps the first two.

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether applying a function to fewer arguments than it declares is automatic, or needs a construct per call site.
- Which arguments can be fixed in advance: only the leading ones, either side of an operator, or any named argument.
- Whether the "several arguments" form and the "one tuple of arguments" form are distinct, and whether `curry` / `uncurry` exist to go between them.
- Whether a partially applied function keeps the type of an ordinary function.

## Sources

- LYAH, «Higher order functions» — `../../official/lyah/source_md/higher-order-functions.md` («Curried functions», «Lambdas»)
- wiwinwlh, «Basics» — `../../official/wiwinwlh/tutorial.md` («Functions», «Currying», «Operators and Sections»)
- The two `curry` / `uncurry` round trips as equations: not covered by the mirrored manuals — bibliography: Haskell 2010 Language Report, «Standard Prelude» (the definitions of `curry`, `uncurry`, `fst` and `snd`).
