# Immutable data — `immutable-data`

> **Denotes.** A value that never changes once it is created: an update is a new value, and the old one stays as valid as before.

**Tier:** 1 · **Book ficha:** `B02` · **Law runs:** — (no executable law: `v == v` cannot fail for a value in pure code; persistence is guaranteed by the language, not a property to sample)

## The problem it solves

A structure changed in place destroys information: every other holder of it now sees data they never asked for, so the order of calls matters, a snapshot needs a copy, and no two pieces of code can share one structure safely.
LYAH's example: "we didn't insert an element into a tree by modifying some tree in place. Our function for inserting into a binary search tree actually returned a new tree, because it can't change the old one" (LYAH, «Input and output»).
With immutable data both versions survive a change: "we can always refer to older versions of data structures even after we've changed them, so to speak" (LYAH, «Zippers»).

## In Haskell

Nothing is reassigned after a definition: "you also can't set a variable to something and then set it to something else later" (LYAH, «Introduction»). Every operation on data is a function that *returns* a value.

```haskell
xs = [1,2,3,4,5,6,7,8]      -- "an immutable list of numbers" (LYAH, «Introduction»)
5:[1,2,3,4,5]               -- ==> [5,1,2,3,4,5]: a new list, built with `:`
[1,2,3,4] ++ [9,10,11,12]   -- ==> [1,2,3,4,9,10,11,12]: a new list, built with `++`
```

LYAH calls `doubleMe`, used on a list, a function that "multiplies every element by 2 and then returns a new list" (LYAH, «Introduction»).

## Laws

No law of its own in the mirrors: it is the data-side face of `pure-function`.

- `n == e` whenever `n = e` — a name never changes its meaning (LYAH, «Starting out»).
- `v == v` after any use of `v` — using a value does not change it; an update returns a new one (LYAH, «Input and output»).
- Persistence: after `ys = f xs`, both `xs` and `ys` are usable — "we have access to our old file system ... as well as the new one" (LYAH, «Zippers»).
- Sharing — the new value points at the untouched part instead of copying it — is stated by the sibling note below, not by the mirrors.

## The trap

Two opposite mistakes: that immutability forces a full copy on every update, or that every update is free. LYAH draws the line by *shape*, not by size:

```haskell
4:[1,2,3]     -- "putting something at the beginning of a list using the `:` operator ... is instantaneous"
[1,2,3] ++ [4] -- "Haskell has to walk through the whole list on the left side of `++`"
```

Both build a new list; only the second pays for the length of the old one. The sibling note gives the reason: updates share structure instead of copying, so "immutability's cost is a myth for everyday data shapes".

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether immutability is the default or an opt-in, per value and per collection.
- Whether "an update returns a new value and the old one is still valid" holds for the standard collections, or must be rebuilt on each use.
- Whether old versions cost nothing (shared structure) or a full copy.
- Whether a mutable value can reach code that expects an immutable one (aliasing).
- Which end of a structure is the cheap one to extend.

## Sources

- LYAH, «Introduction» — `../../official/lyah/source_md/introduction.md` («So what's Haskell?»)
- LYAH, «Starting out» — `../../official/lyah/source_md/starting-out.md` («Baby's first functions», «An intro to lists»)
- LYAH, «Input and output» — `../../official/lyah/source_md/input-and-output.md` (opening of the chapter)
- LYAH, «Zippers» — `../../official/lyah/source_md/zippers.md`
- Sibling note, not a mirror (under `~/Projects/`, outside this repo): `fp-kb/notes/okasaki-persistence-in-one-paragraph.md` — persistence and structural sharing.
- Structural sharing and the cost of persistent updates: not covered by the mirrored manuals — bibliography: Okasaki, *Purely Functional Data Structures* (Cambridge University Press, 1998).
