# Total functions — `total-functions`

> **Denotes.** A function that returns a value of its result type for every value of its argument type.

**Tier:** 2 · **Book ficha:** `B21` · **Law runs:** — (no executable law: totality ranges over every input, infinite ones included, and a property only samples finite ones)

## The problem it solves

A signature `[a] -> a` promises a value for every list, and `head` cannot keep that promise for
`[]`. The type does not say so. wiwinwlh: "the compiler can't reason about the runtime safety of partial functions purely from the information specified in the language and as such the proof of safety is left to the user to guarantee" (lines 6776-6778).

And the guarantee rests on a person: "like any unchecked property its safety or not-safety is going to depend on the diligence of the programmer" (wiwinwlh, lines 6779-6782).

LYAH shows the failure: `charName 'h'` dies with `*** Exception: ... Non-exhaustive patterns in
function charName` (lines 85-86).

## In Haskell

```haskell
head    :: [a] -> a             -- partial: the empty list        wiwinwlh, line 6786
headMay :: [a] -> Maybe a       -- total: Nothing when undefined  wiwinwlh, lines 6840 and 6847
```

A partial function does not terminate with a value for all inputs; a total function "terminates and is always defined for all inputs" (wiwinwlh, lines 6771-6773).

The manual lists the Prelude's partial functions by where they fail: empty lists (`head`,
`init`, `tail`, `last`, `maximum`...), `Nothing` (`fromJust`), invalid strings (`read`), infinite
lists (`sum`, `product`, `reverse`), negative numbers (`(!!)`, `toEnum`) (lines 6791-6830).

The total replacements come in three shapes: `May` (return `Nothing`), `Def` (a default value)
and `Note` (`error` with a message — "is not safe, but slightly easier to debug", lines
6842-6843).

Three sources of partiality that the type accepts without a word:

- A pattern match with no catch-all clause. LYAH: "we should always include a catch-all pattern so that our program doesn't crash if we get some unexpected input" (lines 89-90).

- Guards that can all be false: "If it evaluates to `False`, checking drops through to the next guard and so on" (LYAH, line 289) — hence the last guard is usually `otherwise`, which
  catches everything (lines 298-299).

- The bottom: `undefined :: a`, a value in every type (wiwinwlh, lines 2715-2722).

## Laws

No law runs. The contract of a total replacement is a rule in words, "return Nothing when the function is not defined for the inputs" (wiwinwlh, line 6840). For `headMay` that gives one
equation:

- `headMay [] = Nothing` — the one input where `head` is undefined (lines 6799-6801)

## The trap

The belief that the compiler accepted it, so it is safe. It is not: partiality is invisible in
the type (wiwinwlh, lines 6776-6783).

The sneakiest cases are total on every finite list. `sum`, `product` and `reverse` are listed
as "Partial for infinite lists" (wiwinwlh, lines 6819-6823): a test suite with finite inputs
never meets the failure. The `Note` replacements do not fix it either: they are still partial
(lines 6842-6843).

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Can failure be part of the result type, so that the caller has to handle it?
- Are missing cases reported at compile time, at run time, or never? (The mirrors show a
  run-time exception only — compile-time exhaustiveness is **not covered by the mirrored manuals**.)
- Is the total variant the default and the partial one the exception?
- Is a function that never returns on an unbounded input considered unsafe?

## Sources

- LYAH, «Syntax in functions» — `../../official/lyah/source_md/syntax-in-functions.md` (lines 84-92 and 285-300)
- wiwinwlh, «Partial Functions» and «Replacing Partiality» — `../../official/wiwinwlh/tutorial.md` (lines 6768-6858); «Bottoms» (lines 2712-2727)
