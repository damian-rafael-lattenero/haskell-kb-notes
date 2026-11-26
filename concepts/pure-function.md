# Pure function and referential transparency — `pure-function`

> **Denotes.** A function whose result depends only on its arguments, so that repeating a call or replacing it by its result never changes the meaning of the program.

**Tier:** 1 · **Book ficha:** `B01` · **Law runs:** — (no executable law: the equations are guaranteed by the language for every pure function, so there is no instance at which they could fail)

## The problem it solves

A function that reads or changes something outside its arguments cannot be understood from its definition alone: the same call may answer differently twice, and no result can be reused or reordered without replaying a history. LYAH's picture: in an imperative language "you have no guarantee that a simple function that should just crunch some numbers won't burn down your house, kidnap your dog and scratch your car with a potato" (LYAH, «Input and output»).
With purity "if a function is called twice with the same parameters, it's guaranteed to return the same result" (LYAH, «Introduction»), so a function can be checked on its own and used as a brick for bigger ones.

## In Haskell

There is no purity marker in a signature: every function is pure, and an effect shows in the *type* of the computation that performs it.

```haskell
doubleUs x y = doubleMe x + doubleMe y   -- a definition: what the result is

main :: IO ()                            -- an effect: `IO` in the type
main = do
  print "Enter a number"
  n <- getLine
  print ("You entered: " ++ n)
```

wiwinwlh: side effects "are encoded in the type system". LYAH: the system "neatly separates the part of our program that is pure and the part of our program that is impure".

## Laws

- `f a == f a` — the same call always gives the same result (LYAH, «Introduction»; «Input and output»).
- `n == e` whenever `n = e` — a definition and its name "can be used interchangeably" (LYAH, «Starting out»).
- "One value is as good as another in Haskell if it represents the same thing" (LYAH, «Zippers»): computing `f a` once and reusing the result is as good as computing it again.

## The trap

Purity does not mean "no effects". wiwinwlh opens its section on side effects with: "Contrary to a common misconception, side effects are an integral part of Haskell programming", and the point "certainly does not mean trying to avoid side effects altogether". The effects are not removed: they are typed and kept apart from the pure core.

```haskell
main :: IO ()
main = print "Hello World"   -- a complete program whose whole purpose is an effect
```

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether purity is *checked* (a type says so) or only *promised* (naming, review, lint).
- Where an effect is written down: in a type, or nowhere.
- Whether "same call, same result" is guaranteed by the language or by the discipline of each author.
- Whether the type checker can separate a pure core from an effectful edge.

## Sources

- LYAH, «Introduction» — `../../official/lyah/source_md/introduction.md` («So what's Haskell?»)
- LYAH, «Starting out» — `../../official/lyah/source_md/starting-out.md` («Baby's first functions»)
- LYAH, «Input and output» — `../../official/lyah/source_md/input-and-output.md` (opening of the chapter)
- LYAH, «Zippers» — `../../official/lyah/source_md/zippers.md`
- wiwinwlh, «Basics» — `../../official/wiwinwlh/tutorial.md` («What is Haskell?», «Functions», «Side Effects»)
- A formal definition of referential transparency: not covered by the mirrored manuals — bibliography: Søndergaard & Sestoft, *Referential transparency, definiteness and unfoldability* (Acta Informatica).
