# Sum and product types — `sum-product-types`

> **Denotes.** A type built from other types in two ways — a product holds several values at once, a sum holds exactly one of several alternatives — and every algebraic data type is a sum of products.

**Tier:** 1 · **Book ficha:** `B06` · **Law runs:** — (no executable law: construction and matching are one operation read in two directions; there is no equation beyond the definition)

## The problem it solves

A value that is "a circle or a rectangle" cannot be one tuple: `(43.1, 55.0, 10.4)` "could also represent a 3D vector or anything else" (LYAH, «Algebraic data types intro»), and nothing in it says which case it is. Code then checks flags, casts, or mixes the cases silently.
With a sum, the type lists the alternatives and each one carries its own fields; with a product, the fields travel together as one value.

## In Haskell

```haskell
data Bool = False | True                                  -- a sum: `|` is read as *or*
data Point = Point Int Int                                -- a product (wiwinwlh)
data Point = Point { x :: Int, y :: Int }                 -- the same product, with named fields (wiwinwlh)
data Shape = Circle Float Float Float | Rectangle Float Float Float Float   -- a sum of two products (LYAH)

Circle :: Float -> Float -> Float -> Shape                -- a value constructor is a function
surface :: Shape -> Float
surface (Circle _ _ r) = pi * r ^ 2
surface (Rectangle x1 y1 x2 y2) = (abs $ x2 - x1) * (abs $ y2 - y1)
```

"All datatypes in Haskell can be expressed as sums of products. A sum type is a set of options that is delimited by a pipe ... While a product type is a combination of a set of typed values, potentially named by record fields" (wiwinwlh, «Algebraic Datatypes»).

## Laws

No law of its own in the manuals: the identities are construction read in one direction and matching in the other.

- A value of a sum is exactly one of its options: "A datatype can only ever be inhabited by a single value from a sum type" (wiwinwlh).
- `surface (Circle _ _ r) == pi * r ^ 2` — a function on a sum is written per constructor (LYAH).
- `firstName (Person f _ _ _ _ _) == f` — matching a product gives its fields back (LYAH, «Record syntax»).
- `head' (x:_) == x` — the same whether written as clauses or as a `case`: "These two pieces of code do the same thing and are interchangeable" (LYAH, «Case expressions»).

## The trap

Using a value constructor as if it were the type:

```haskell
surface :: Circle -> Float   -- wrong: "Circle is not a type, Shape is"
surface :: Shape -> Float    -- right
```

A constructor is a function that *builds* a value; only the type name goes into a signature (LYAH).
A second trap, of design: a product of two independent sums admits malformed values — wiwinwlh's `Card` with `suit = Hearts` and `color = Black` — against the philosophy of making "invalid states unrepresentable" at compile-time. Its remedy: do not export the constructors; export only functions that enforce the rule.

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether a type can have several alternatives, each with its own fields, in the language itself.
- Whether several values can be grouped into one type, with named fields.
- Whether a constructor is an ordinary function: curried, partially applicable, composable.
- Whether a value outside the listed alternatives can be built at all.
- Whether the ways of building a value can be restricted, exposing functions instead of constructors.

## Sources

- LYAH, «Making our own types and typeclasses» — `../../official/lyah/source_md/making-our-own-types-and-typeclasses.md` («Algebraic data types intro», «Record syntax»)
- LYAH, «Syntax in functions» — `../../official/lyah/source_md/syntax-in-functions.md` («Case expressions»)
- wiwinwlh, «Basics» — `../../official/wiwinwlh/tutorial.md` («Types», «Algebraic Datatypes»)
