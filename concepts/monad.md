# Monad — `monad`

> **Denotes.** A context in which each step may choose the next step from its own result, the context being carried through the whole chain.

**Tier:** 1 · **Book ficha:** `B13` · **Law runs:** `../laws/test/Canon/Monad.hs`

## The problem it solves

With `fmap` and `<*>` the shape of a computation is fixed in advance. As soon as the second step depends on the result of the first, lifting it leaves "something of type `m (m b)` — but now we are stuck ... we have no way to *collapse* multiple `m`'s into one" (Typeclassopedia).
LYAH asks: "if you have a value with a context, `m a`, how do you apply to it a function that takes a normal `a` and returns a value with a context?" (LYAH, «A fistful of monads»).
`>>=` answers it: "`x >>= k` is a computation which runs `x`, and then uses the result(s) of `x` to *decide* what computation to run second" (Typeclassopedia).

## In Haskell

```haskell
class Applicative m => Monad m where
    return :: a -> m a
    return = pure

    (>>=) :: m a -> (a -> m b) -> m b

    (>>) :: m a -> m b -> m b
    x >> y = x >>= \_ -> y

instance Monad Maybe where
    Nothing >>= f = Nothing
    Just x >>= f  = f x
```

"`(>>=)` ... is often called *bind*" and is "what makes `Monad` strictly more powerful than `Applicative`" (Typeclassopedia). The same `>>=` serves every context: possible failure (`Maybe`, `Either e`), several results (`[]`), `IO`, `Writer`, `Reader`, `State` (Typeclassopedia, «Instances»).

## Laws

Stated with the arguments applied, as LYAH and the Typeclassopedia give them (wiwinwlh states the first two in the same form, and that "all monad instances must satisfy three laws"):

- `forall k a. (return a >>= k) == k a` — left identity.
- `forall m. (m >>= return) == m` — right identity.
- `forall m k h. (m >>= (\x -> k x >>= h)) == ((m >>= k) >>= h)` — associativity: "the nesting of operations shouldn't matter" (LYAH).
- `forall g a. ((return >=> g) a) == g a`, `forall g a. ((g >=> return) a) == g a`, `forall g h k a. (((g >=> h) >=> k) a) == ((g >=> (h >=> k)) a)` — the same three as composition: "`return` is the identity of `(>=>)`, and that `(>=>)` is associative".
- `forall a. return a == pure a` — "they should always denote the same value (although this cannot be enforced)".

Instances: `Maybe Bool`, `Either Bool Bool`, `[Bool]`, and the pair functor with a monoid annotation, `(,) All` over `Bool`. That the pair functor is a `Monad` only when its annotation is a `Monoid` is not covered by the mirrored manuals — measured with GHC 9.12.2, whose type checker asks for `Monoid Bool` when `(,) Bool` is bound — bibliography: the `base` library, `Control.Monad` (the instances of `Monad`).

## The trap

The word `return`. "Just a reminder: `return` is nothing like the `return` that's in most other languages. It doesn't end function execution or anything, it just takes a normal value and puts it in a context" (LYAH):

```haskell
return "WHAT" :: Maybe String    -- ==> Just "WHAT"
```

Second trap: `>>` ignores the *result* of its left side, not its *effects* — `Nothing >> Just 1` is `Nothing` (Typeclassopedia). Third: an instance is not yet a monad — "Just because something is made an instance of the `Monad` type class doesn't mean that it's a monad" (LYAH).

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether a chain of context-carrying steps can be written with the context handled once, by the chaining operator.
- Whether the second step can be chosen from the first step's result.
- Whether the chain obeys identity and associativity laws.
- Whether one abstraction covers very different contexts: failure, several results, state, output.
- Whether a notation exists to write the chain as sequential steps (`do`).

## Sources

- LYAH, «A fistful of monads» — `../../official/lyah/source_md/a-fistful-of-monads.md` (opening of the chapter, «The Monad type class», «Monad laws»)
- LYAH, «For a few monads more» — `../../official/lyah/source_md/for-a-few-monads-more.md` («Error error on the wall»)
- Typeclassopedia, «Monad» — `../../official/typeclassopedia/typeclassopedia.md` («Definition», «Instances», «Intuition», «Laws»)
- wiwinwlh, «Monads» — `../../official/wiwinwlh/tutorial.md` («Monad Methods», «Monad Laws»)
