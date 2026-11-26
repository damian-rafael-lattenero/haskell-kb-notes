# `IO` and effects at the edge — `io-effects-edge`

> **Denotes.** A description of an interaction with the world, marked by the type `IO`, that happens only when the runtime performs it.

**Tier:** 2 · **Book ficha:** `B20` · **Law runs:** — (no executable law: two `IO` actions cannot be compared for equality, so no equation over `IO` can become a property)

## The problem it solves

A pure function can do only one thing: "calculate something and return it as a result" (LYAH,
«Introduction», line 50).

A program must also read and write. Haskell does not give up purity for that: side effects
"are encoded in the type system" (wiwinwlh, line 2579).

Its models of effect "draw clear lines between effectful code and pure code" (wiwinwlh, lines
2581-2583).

And reasoning about where effects can exist "certainly does not mean trying to avoid side effects altogether!" (wiwinwlh, lines 2584-2586).

## In Haskell

```haskell
main = putStrLn "hello, world"                 -- LYAH, line 45
putStrLn "hello, world" :: IO ()               -- LYAH, line 81
getLine  :: IO String                          -- LYAH, lines 124-125

main = do                                      -- LYAH, lines 101-104
    putStrLn "Hello, what's your name?"
    name <- getLine
    putStrLn ("Hey " ++ name ++ ", you rock!")
```

LYAH: `main` "always has a type signature of" `main :: IO *something*` (line 115).

wiwinwlh: a value of type `IO a` "is a computation which, when performed, does some I/O before returning a value of type" `a` — these computations are called actions (lines 4102-4104).

The ones that reach the world are those executed in `main`: they "are the means by which a program can operate on or access information from the external world" (wiwinwlh, lines
4105-4106).

`IO` is a monad (wiwinwlh, line 4101): "Haskell does, in fact, single out monads for special attention by making them the framework in which to construct I/O operations" (Typeclassopedia,
line 464).

## Laws

No law of `IO` itself runs: `IO` is a `Monad`, so the three monad laws are its contract, and
they are green in `../laws/test/Canon/Monad.hs` for other monads only. The manuals' rules are
structural:

- An effectful value has `IO` in its type: that is how the type system separates effectful code
  from pure code (wiwinwlh, lines 2577-2583).
- `name <- getLine` reads as "**perform the I/O action `getLine` and then bind its result value to `name`**" (LYAH, line 134); since `getLine :: IO String`, `name` is a `String` (lines
  131-135).
- `do` glues several I/O actions into one, whose type is that of the last one (LYAH, lines
  110-113).

## The trap

An `IO` value is a description, not the act. LYAH asks of `name <- getLine` — "Does it really?"
(lines 118-120) — and answers that it does not: the action is performed and only then its result
bound (lines 131-134).

A computation of type `IO a` does something only "when performed" (wiwinwlh, line 4102), and the
performed ones are those executed in `main` (line 4105).

The other half of the trap is the edge itself. With lazy IO, evaluating decides when effects
happen: "this method ties the ordering of IO effects to evaluation order which is difficult to reason about in the large" (wiwinwlh, lines 12701-12703).

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Is an effect visible in the type of the value that carries it?
- Can pure and effectful code be told apart by the compiler, or only by reading the body?
- Is there one place where effects are performed, the edge, with a pure core inside it?
- Once performed, does the result become an ordinary value that pure code can use?

## Sources

- LYAH, «Input and output» — `../../official/lyah/source_md/input-and-output.md` (lines 45-135)
- LYAH, «Introduction» — `../../official/lyah/source_md/introduction.md` (line 50)
- wiwinwlh, «Side Effects», «IO Monad» and «Lazy IO» — `../../official/wiwinwlh/tutorial.md` (lines 2574-2593, 4098-4119 and 12689-12713)
- Typeclassopedia, § Monad — `../../official/typeclassopedia/typeclassopedia.md` (line 464)
