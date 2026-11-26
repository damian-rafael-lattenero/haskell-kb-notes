# Function composition — `composition`

> **Denotes.** An operation on two functions that yields the function applying the second first and then the first — a new function, built without mentioning its argument.

**Tier:** 1 · **Book ficha:** `B05` · **Law runs:** `../laws/test/Canon/Composition.hs`

## The problem it solves

Nested calls — `f (g (h x))` — read inside-out, name an intermediate argument that adds nothing, and need a fresh lambda for every pipeline.
"Sure, can use lambdas for that, but many times, function composition is clearer and more concise" (LYAH, «Function composition»).
"You can take simple functions and use composition as glue to form more complex functions" (same section).

## In Haskell

```haskell
(.) :: (b -> c) -> (a -> b) -> a -> c
f . g = \x -> f (g x)

($) :: (a -> b) -> a -> b   -- function application with the lowest precedence, right-associative
f $ x = f x
```

"`f` must take as its parameter a value that has the same type as `g`'s return value" (LYAH).

```haskell
map (\x -> negate (abs x)) [5,-3,-6,7,-3,2,-19,24]
map (negate . abs)        [5,-3,-6,7,-3,2,-19,24]   -- the same result

fn x = ceiling (negate (tan (cos (max 50 x))))
fn = ceiling . negate . tan . cos . max 50          -- point-free style
```

"Function composition is right-associative, so we can compose many functions at a time" (LYAH); the fixity is `infixr 9 .` (wiwinwlh, «Operators and Sections»).

## Laws

Each equation between functions is stated with its argument applied:

- `forall f g x. (f . g) x == f (g x)` — the definition (LYAH; wiwinwlh).
- `forall f x. (id . f) x == f x` — left identity.
- `forall f x. (f . id) x == f x` — right identity.
- `forall f g h x. ((f . g) . h) x == (f . (g . h)) x` — associativity.

Instances: `f`, `g`, `h :: t -> t` with `t` among `Maybe Bool`, `Either Bool Bool`, `[Bool]` and `(Bool, Bool)` (the last as the pair functor `(,) Bool`).

The last three are the laws of `Category`, of which functions are the instance: the Typeclassopedia asks to "imagine the type variable `cat` replaced by the function constructor `(->)`", and there "we recover precisely the familiar identity function `id` and function composition operator `(.)`"; "the only laws ... are that `id` should be the identity of `(.)`, and `(.)` should be associative" (Typeclassopedia, «Category»).

## The trap

Composing a function that still expects more than one argument. Each link of a chain takes one argument, so the other ones are fixed by partial application first:

```haskell
sum (replicate 5 (max 6.7 8.9))
(sum . replicate 5 . max 6.7) 8.9   -- `max 6.7` first, `sum` last: `.` runs right to left
```

LYAH: "we usually have to partially apply them just so much that each function takes just one parameter". And a long chain is not a virtue: "making long chains of function composition is discouraged".

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether an operator or method builds a new function from two, checking that the output type of the second is the input type of the first.
- Whether a function can be defined without naming its argument (point-free style).
- Whether the reading order is the execution order, or the reverse.
- Whether grouping is irrelevant — three functions composed two ways give the same function.
- Whether there is an identity function to compose with.

## Sources

- LYAH, «Higher order functions» — `../../official/lyah/source_md/higher-order-functions.md` («Function application with $», «Function composition»)
- wiwinwlh, «Basics» — `../../official/wiwinwlh/tutorial.md` («Operators and Sections», «Function Composition»)
- Typeclassopedia, «Category» — `../../official/typeclassopedia/typeclassopedia.md`
