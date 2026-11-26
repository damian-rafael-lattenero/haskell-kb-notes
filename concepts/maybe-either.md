# `Maybe` and `Either` — `maybe-either`

> **Denotes.** The outcome of a computation that may fail, carried as an ordinary value: `Maybe a` says only *that* it failed, `Either e a` also says *why*.

**Tier:** 1 · **Book ficha:** `B07` · **Law runs:** `../laws/test/Canon/MaybeEither.hs`

## The problem it solves

Without it a failure travels as a null, a sentinel value or an exception: invisible in the signature and easy to ignore where the call is made. Two steps that may each fail then need a check after every call.
"Sometimes, `Maybe a` isn't good enough because `Nothing` doesn't really convey much information other than that something has failed" (LYAH, «Type synonyms»).
"`Either e a` ... allows us to incorporate a context of possible failure to our values while also being able to attach values to the failure" (LYAH, «Error error on the wall»).

## In Haskell

```haskell
data Maybe a = Nothing | Just a
data Either a b = Left a | Right b deriving (Eq, Ord, Read, Show)

lockerLookup :: Int -> LockerMap -> Either String Code   -- a lookup that "can fail in two ways"

applyMaybe :: Maybe a -> (a -> Maybe b) -> Maybe b        -- `>>=` for Maybe, before the type class
applyMaybe Nothing f  = Nothing
applyMaybe (Just x) f = f x

instance Monad (Either e) where
    return x = Right x
    Right x >>= f = f x
    Left err >>= f = Left err
```

"Errors use the `Left` value constructor while results use `Right`" (LYAH). wiwinwlh: bind "simply threads a `Right` value through the monad and 'short-circuits' evaluation when a `Left` is introduced".

## Laws

Stated with the arguments applied:

- `forall f x. (Just x >>= f) == f x` — feeding a success applies the function (LYAH: `applyMaybe (Just x) f = f x`).
- `forall f. (Nothing >>= f) == Nothing` — a failure on the left short-circuits.
- `forall m. (m >>= Just) == m` — right identity; for `Maybe`, `return` "is defined as `Just`".
- `forall f g m. ((m >>= f) >>= g) == (m >>= (\x -> f x >>= g))` — the nesting does not matter.
- The same four for `Either e`, from its instance: `(Right x >>= f) == f x`, `(Left e >>= f) == Left e`, `(m >>= Right) == m`, `((m >>= f) >>= g) == (m >>= (\x -> f x >>= g))`.

These are the laws of `monad` instantiated at the two types; LYAH states them on `Maybe`. Instances to test: the values of `Maybe Bool` and `Either Bool Bool`. `[]` and `(,) a` carry no failure channel; they are exercised in `Monad.hs` and `Applicative.hs`.

## The trap

Wrapping the result in `Maybe` does not make the function handle failure:

```haskell
unsafe :: Num a => Maybe a -> Maybe a
unsafe (Just x) = Just $ x + 1
```

Passing `Nothing` "will cause the program to crash at runtime. However, this function is an otherwise valid, type-checked program" (wiwinwlh, «Exhaustiveness»): the match is *non-exhaustive*, and `-fwarn-incomplete-patterns` is what reports it. For `Either`, LYAH adds: "pattern match failures in `do` notation will result in a runtime exception, not a `Left` value".

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether "absent" is a value of the result type itself, or lives outside the type system.
- Whether a failure can carry a payload of its own type, inside the same type as the result.
- Whether a value that may be absent can be used without handling the absent case.
- Whether a failure short-circuits a chain of calls by itself, or each call must check it and pass it on.
- Whether the compiler can report a case that is not handled.

## Sources

- LYAH, «Making our own types and typeclasses» — `../../official/lyah/source_md/making-our-own-types-and-typeclasses.md` («Type parameters», «Type synonyms»)
- LYAH, «A fistful of monads» — `../../official/lyah/source_md/a-fistful-of-monads.md` («Getting our feet wet with Maybe», «Monad laws»)
- LYAH, «For a few monads more» — `../../official/lyah/source_md/for-a-few-monads-more.md` («Error error on the wall»)
- wiwinwlh — `../../official/wiwinwlh/tutorial.md` («Exhaustiveness», «Error Handling» › «Either Monad»)
