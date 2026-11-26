# Applicative — `applicative`

> **Denotes.** A context in which a function that is already inside a context can be applied to a value inside one, and any plain value can be placed into an empty context.

**Tier:** 1 · **Book ficha:** `B12` · **Law runs:** `../laws/test/Canon/Applicative.hs`

## The problem it solves

`fmap` lifts a plain function, and stops there. It cannot apply a function that is itself wrapped: "what if that function `a -> b` is already wrapped inside a functor value? Like, what if we have `Just (*3)`, how do we apply that to `Just 5`?" (LYAH, «A fistful of monads»).
"`fmap` doesn't allow us to apply a function which is itself in a context to a value in a context. `Applicative` gives us just such a tool" (Typeclassopedia). A function of several arguments is then applied one argument at a time: `(*) <$> Just 2 <*> Just 8` gives `Just 16` (LYAH).

## In Haskell

```haskell
class Functor f => Applicative f where
  pure  :: a -> f a
  (<*>) :: f (a -> b) -> f a -> f b

instance Applicative Maybe where
  pure              = Just
  Nothing <*> _     = Nothing
  _ <*> Nothing     = Nothing
  Just f <*> Just x = Just (f x)
```

"`(<*>)` is just function application within a computational context"; `pure` creates "some sort of 'default' container or 'effect free' context" (Typeclassopedia). "Every `Applicative` must also be a `Functor`".

## Laws

Stated with the arguments applied, as the Typeclassopedia and wiwinwlh give them. "They are all concerned with making sure that `pure` deserves its name":

- `forall v. pure id <*> v == v` — identity.
- `forall f x. pure f <*> pure x == pure (f x)` — homomorphism.
- `forall u y. u <*> pure y == pure ($ y) <*> u` — interchange.
- `forall u v w. u <*> (v <*> w) == pure (.) <*> u <*> v <*> w` — composition.
- `forall g x. fmap g x == pure g <*> x` — the relation to `Functor`.

Instances: `Maybe Bool`, `Either Bool Bool`, `[Bool]`, and the pair functor with a monoid annotation, `(,) All` over `Bool`.

## The trap

Reaching for `Applicative` when the next step depends on the previous result. Its structure is fixed: "The structure of an `Applicative` computation is fixed, whereas the structure of a `Monad` computation can change based on intermediate results" (Typeclassopedia). Lifting a step `k :: a -> m b` over `x :: m a` with `fmap` leaves "something of type `m (m b)` — but now we are stuck ... we have no way to *collapse* multiple `m`'s into one". That collapse is `monad`.
In the other direction, wiwinwlh's rule of thumb: "whenever we would use `m >>= return . f` what we probably want is an applicative functor, and not a monad".

## What other languages lack

Gap seeds for phase P2 — only the gap, no equivalence claim:

- Whether a function inside a context can be applied to a value inside the same context with one operation.
- Whether a plain value can be put into a context without effects, and whether that way is unique.
- Whether a function of several arguments can be lifted over several context values (`f <$> a <*> b`).
- Whether the shape of a computation is fixed in advance — the limit that separates it from `monad`.
- Whether these operations are bound by laws.

## Sources

- Typeclassopedia, «Applicative» — `../../official/typeclassopedia/typeclassopedia.md` («Definition», «Laws»); «Monad» («Intuition»: the fixed structure, `m (m b)`)
- LYAH, «A fistful of monads» — `../../official/lyah/source_md/a-fistful-of-monads.md` (opening of the chapter: the question `<*>` answers)
- LYAH, «Functors, applicative functors and monoids» — `../../official/lyah/source_md/functors-applicative-functors-and-monoids.md` («Applicative functors»: `pure` and `<*>`)
- wiwinwlh, «Applicatives» — `../../official/wiwinwlh/tutorial.md` (the class, the four laws, the `Maybe` instance)
