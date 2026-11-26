# The `newtype` keyword — `newtype`

> **Denotes.** A new type with exactly the values of an existing one and no runtime cost, used to give those values a different identity.

**Tier:** 2 · **Book ficha:** `B17` · **Law runs:** — (no executable law: a `newtype` has the values of the type it wraps, so there is no equation beyond "it is another type")

## The problem it solves

A type already has an instance of a class and a second one is needed, or two values with the
same representation must not be mixed. With `data`, wrapping and unwrapping costs something at
run time; with `type`, there is no new type at all. `newtype` exists "exactly for these cases
when we want to just take one type and wrap it in something to present it as another type"
(LYAH, line 1168). wiwinwlh gives the everyday case: velocity and other quantities are all
doubles, and "the user may not want to mix doubles with other vector quantities" (lines
2697-2700).

## In Haskell

```haskell
newtype ZipList a = ZipList { getZipList :: [a] }      -- LYAH, line 1172
newtype Writer w a = Writer { runWriter :: (a, w) }    -- LYAH, line 221
newtype DiffList a = DiffList { getDiffList :: [a] -> [a] }   -- LYAH, line 512
```

- Exactly one constructor with exactly one field (LYAH, lines 1183 and 1194).
- Zero cost: Haskell "can get rid of the wrapping and unwrapping once it resolves which value
  is of what type" (LYAH, lines 1179-1180); the type "will be represented as simply just a
  machine double with no overhead" (wiwinwlh, lines 2706-2707).
- Instances can be derived for `Eq`, `Ord`, `Enum`, `Bounded`, `Show` and `Read`, provided the
  wrapped type has them (LYAH, lines 1196-1198).
- The `Writer` wrapper exists "so that it can be made an instance of `Monad` and that its type is
  separate from a normal tuple" (LYAH, line 224).

## Laws

No law runs. The rules are structural, and the compiler checks them:

- One constructor, one field — not several constructors, not zero fields (LYAH, lines 1183-1194).
- Same values, same representation, different type (wiwinwlh, lines 2692-2695).

## The trap

`type` is not a weaker `newtype`: it is no new type. `type IntList = [Int]` only gives "another
name to an already existing type"; the two names "can be used interchangeably" and "we don't
get an `IntList` value constructor" (LYAH, § `type` vs. `newtype` vs. `data`, lines 1385-1395).
So a synonym gives no second instance and no protection against mixing. Smallest contrast:
`type Celsius = Double` lets a Celsius be used as any `Double`; `newtype Celsius = Celsius
Double` does not. A second fact from the same chapter: a `newtype` "is also lazier" than `data`
(lines 1305-1306), so a `newtype` wrapper is not a strict field.

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Can a distinct type reuse another's representation with zero runtime cost?
- Can one underlying type carry several instances of one interface, through wrappers?
- Is the wrapper erased, or boxed?
- Is there a naming-only alias, and is it distinguishable from a real new type?

## Sources

- LYAH, «Functors, applicative functors and monoids» — `../../official/lyah/source_md/functors-applicative-functors-and-monoids.md` (§ The newtype keyword, lines 1166-1200; § On newtype laziness, 1302-1322; § `type` vs. `newtype` vs. `data`, 1381-1398)
- LYAH, «For a few monads more» — `../../official/lyah/source_md/for-a-few-monads-more.md` (lines 212-225 and 507-518)
- wiwinwlh, «Newtypes» — `../../official/wiwinwlh/tutorial.md` (lines 2687-2710)
