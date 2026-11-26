# Laziness — `laziness`

> **Denotes.** An expression is evaluated only when its result is needed, and only as far as it is needed.

**Tier:** 2 · **Book ficha:** `B16` · **Law runs:** — (no executable law: a property observes a value, never the moment it was computed)

## The problem it solves

Composing three passes over a list should not mean walking it three times. LYAH: for an
imperative language, `doubleMe(doubleMe(doubleMe(xs)))` "would probably pass through the list once and make a copy and then return it" (line 60).

In Haskell it "only does one pass through the list and only when you really need it" (LYAH,
line 67).

It also makes unbounded data usable: `take 24 [13,26..]` takes the first 24 multiples of 13
out of a list that has no end (LYAH, «Starting out», lines 592-599). wiwinwlh states the gain:
algorithms over bounded and unbounded structures "operate over both unbounded and bounded data structures can inhabit the same type signatures and be composed without any additional need to restructure their logic or force intermediate computations" (lines 6273-6276).

## In Haskell

There is no signature: laziness is the evaluation rule of the language.

```haskell
mkInfinite n = n : mkInfinite n        -- wiwinwlh, lines 6268-6270
take 5 $ mkInfinite 4                  -- [4,4,4,4,4]

zip [1..] ["apple", "orange", "cherry", "mango"]
-- [(1,"apple"),(2,"orange"),(3,"cherry"),(4,"mango")]   -- LYAH, lines 870-872
```

"Haskell is **lazy**. That means that unless specifically told otherwise, Haskell won't execute functions and calculate things until it's really forced to show you a result" (LYAH,
«Introduction», lines 55-56).

It is a hybrid: laziness by default, strictness where asked for (wiwinwlh, lines 6283-6287).

## Laws

No law runs. The equations below are the manuals' examples, not verified properties:

- `take 5 (mkInfinite 4) = [4,4,4,4,4]` — only the demanded prefix is computed
- `head [3,4,5,undefined,2,undefined] = 3` — an element that is not needed is never evaluated
  (LYAH, § On newtype laziness, lines 1319-1322)

## The trap

Laziness is free to use and not free to reason about. "It is difficult to write production Haskell code that operates in constant memory without some insight into the evaluation model"
(wiwinwlh, lines 6606-6607).

So many codebases make constructors strict by default, or enable `StrictData`, to "prevent space leaks" (wiwinwlh, line 6609). The same manual shows the shape that grows: `foldl (+) 1
[2..]` is `((((1 + 2) + 3) + 4) + ...)`, one more layer per element (lines 658-659).

The other side: an infinite list is usable only through a consumer that needs a finite prefix —
evaluating it whole "would never finish" (LYAH, «Starting out», line 597).

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Do unbounded and bounded structures share one type, or are there two kinds of algorithm?
  (wiwinwlh, lines 6289-6291, on strict languages that "bifurcate classes of algorithms")
- Does composing passes fuse them, or must each pass build its intermediate in memory?
  (wiwinwlh, lines 6292-6294)
- Is laziness the default, or an opt-in that must be requested per value?
- Is the memory cost of a retained thunk visible or testable?

## Sources

- LYAH, «Introduction» — `../../official/lyah/source_md/introduction.md` (lines 50-68)
- LYAH, «Starting out» — `../../official/lyah/source_md/starting-out.md` (lines 592-599 and 866-872)
- LYAH, «Functors, applicative functors and monoids», § On newtype laziness — `../../official/lyah/source_md/functors-applicative-functors-and-monoids.md` (lines 1304-1322)
- wiwinwlh, «Laziness» — `../../official/wiwinwlh/tutorial.md` (lines 6259-6294, 6606-6622 and 6952-6960)
