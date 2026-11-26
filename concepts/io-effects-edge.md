# `IO` and effects at the edge — `io-effects-edge`

> **Denotes.** A description of an interaction with the world, marked by the type `IO`, that happens only when the runtime performs it.

**Tier:** 2 · **Book ficha:** `B20` · **Law runs:** — (no executable law: two `IO` actions cannot be compared for equality, so no equation over `IO` can become a property)

## The problem it solves

A pure function can do only one thing: "calculate something and return it as a result" (LYAH,
«Introduction», line 50). A program must also read and write. Haskell does not give up purity
for that: side effects "are encoded in the type system" (wiwinwlh, line 2579). Its models "range
from using Monads to building algebraic models of effects that draw clear lines between
effectful code and pure code" — and reasoning about where effects can exist "certainly does not
mean trying to avoid side effects altogether!" (lines 2580-2586).

## In Haskell

```haskell
main = putStrLn "hello, world"                 -- LYAH, line 45
putStrLn :: String -> IO ()                    -- LYAH, line 81
getLine  :: IO String                          -- LYAH, lines 124-125

main = do                                      -- LYAH, lines 101-104
    putStrLn "Hello, what's your name?"
    name <- getLine
    putStrLn ("Hey " ++ name ++ ", you rock!")
```

"`main` always has a type signature of `main :: IO *something*`" (LYAH, line 115). "A value of
type `IO a` is a computation which, when performed, does some I/O before returning a value of
type `a`. These computations are called actions. IO actions executed in `main` are the means by
which a program can operate on or access information from the external world" (wiwinwlh, lines
4102-4106). `IO` is a monad (wiwinwlh, line 4101), and Haskell "singl[es] out monads for special
attention by making them the framework in which to construct I/O operations" (Typeclassopedia,
line 464).

## Laws

No law of `IO` itself runs: `IO` is a `Monad`, so the three monad laws are its contract, and
they are green in `../laws/test/Canon/Monad.hs` for other monads only. The manuals' rules are
structural:

- An effectful value has `IO` in its type; this is what "draw[s] clear lines between effectful
  code and pure code" (wiwinwlh, lines 2579-2583).
- `name <- getLine` reads as "**perform the I/O action `getLine` and then bind its result value
  to `name`**"; `getLine :: IO String`, so `name` is a `String` (LYAH, lines 131-135).
- `do` "glued them into one I/O action", whose type "is the type of the last I/O action inside"
  (LYAH, lines 110-113).

## The trap

An `IO` value is a description, not the act. LYAH asks it directly: `name <- getLine` "looks
like it reads a line from the input and stores it into a variable called `name`. Does it
really?" — it does not; the action is performed and only then its result bound (lines 118-134).
A computation of type `IO a` does something only "when performed" (wiwinwlh, line 4102), and the
performed ones are those "executed in `main`" (line 4105). The other half of the trap is the
edge itself: with lazy IO, evaluating decides when effects happen — "this method ties the
ordering of IO effects to evaluation order which is difficult to reason about in the large"
(wiwinwlh, lines 12701-12703).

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
