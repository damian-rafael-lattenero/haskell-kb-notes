# Pattern matching and exhaustiveness — `pattern-matching`

> **Denotes.** Checking a value against a list of shapes, taking the first one that fits and binding the names inside it — so that a function is defined case by case, one case per shape of the input.

**Tier:** 1 · **Book ficha:** `B08` · **Law runs:** — (no executable law: matching is definitional — the cases are the clauses of the function itself; a missing case is reported by a compiler warning, not by a property)

## The problem it solves

Taking a value apart without it means a chain of tests and accessors: "Without pattern matching, we'd have to make a pretty convoluted if then else tree" (LYAH, «Pattern matching»).
Pattern matching "consists of specifying patterns to which some data should conform and then checking to see if it does and deconstructing the data according to those patterns": the test and the extraction are one step.
The patterns "should enumerate all possible constructors" (wiwinwlh, «Pattern Matching»), and a constructor left out is reported by a compiler warning (wiwinwlh, «Exhaustiveness»).

## In Haskell

```haskell
sayMe :: (Integral a) => a -> String
sayMe 1 = "One!"
sayMe 2 = "Two!"
sayMe 3 = "Three!"
sayMe 4 = "Four!"
sayMe 5 = "Five!"
sayMe x = "Not between 1 and 5"

addVectors :: (Num a) => (a, a) -> (a, a) -> (a, a)
addVectors (x1, y1) (x2, y2) = (x1 + x2, y1 + y2)

head' :: [a] -> a
head' [] = error "No head for empty lists!"
head' (x:_) = x                      -- `_` matches anything; `x:xs` only lists of length 1 or more

capital :: String -> String
capital "" = "Empty string, whoops!"
capital all@(x:xs) = "The first letter of " ++ all ++ " is " ++ [x]   -- an as-pattern
```

"The patterns will be checked from top to bottom and when it conforms to a pattern, the corresponding function body will be used" (LYAH).

## Laws

No law of its own in the manuals; the identities are definitional.

- Clauses are sugar for `case`: `head' xs = case xs of [] -> ...; (x:_) -> x` — "These two pieces of code do the same thing and are interchangeable" (LYAH, «Case expressions»). wiwinwlh: the clause form "simply expands the former in the desugaring phase".
- `first (x, _, _) == x`, `second (_, y, _) == y` — matching gives back each field (LYAH).
- `sum' [] == 0` and `sum' (x:xs) == x + sum' xs` — the empty list and the non-empty list are all the cases a list has: "we've taken care of all possible patterns of a list" (LYAH).

## The trap

The catch-all pattern placed first. It "would catch all the numbers and they wouldn't have a chance to fall through and be checked for any other patterns" (LYAH):

```haskell
factorial n = n * factorial (n - 1)   -- catch-all first: it "would catch all numbers, including 0"
factorial 0 = 1                       -- never reached: "our calculation would never terminate"
```

"Order is important": the most specific patterns first (LYAH).
Second trap: a missing case still compiles — `charName 'h'` dies with "Non-exhaustive patterns in function charName" (LYAH).

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether a value can be taken apart by shape in the function's own parameters, or needs manual tests and accessors.
- Whether the compiler reports a case that is not handled, and whether that can be made an error.
- Whether branches are tried in order, with a catch-all at the end.
- Whether a match is an expression usable in the middle of another expression.
- Whether a part and the whole can be bound at once.

## Sources

- LYAH, «Syntax in functions» — `../../official/lyah/source_md/syntax-in-functions.md` («Pattern matching», «Case expressions»)
- wiwinwlh, «Basics» — `../../official/wiwinwlh/tutorial.md` («Pattern Matching», «Exhaustiveness»)
