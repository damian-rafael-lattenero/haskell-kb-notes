# Free monad and tagless final — `free-monad-tagless-final`

> **Denotes.** A program kept as a pure description — a tree of instructions, or a set of operations behind an interface — whose meaning a later interpreter gives it.

**Tier:** 3 · **Book ficha:** `B23` · **Law runs:** `../laws/test/Canon/FreeMonad.hs`

## The problem it solves

Some programs must be described before they are run. The manual's second use of free monads is
"to build embedded domain-specific languages to describe computations" (wiwinwlh, lines
8141-8142): it builds up a pure description first, and only then the translation into an
effectful IO computation (line 8143).

Its first example has no effect at all: a free monad over the `Maybe` functor models
computations that can diverge (lines 8134-8136 and `partiality.hs`).

The stack of mtl transformers has a known cost: adding a new transformer inside business logic
means deriving "a large number of boilerplate instances" (wiwinwlh, lines 4805-4806).

Tagless final answers from the other side: its terms are "functions bound to typeclasses rather than data constructors" (wiwinwlh, lines 8847-8848).

So a language can be extended "without changing the base" (wiwinwlh, line 8853), and the
interpreter logic stays invariant under the extension (line 8854).

## In Haskell

```haskell
data Free f a                       -- free_impl.hs, lines 4-6
  = Pure a
  | Free (f (Free f a))

Pure a >>= f = f a                 -- same file, lines 23-24
Free f >>= g = Free (fmap (>>= g) f)

iter :: Functor f => (f a -> a) -> Free f a -> a     -- same file, lines 35-37
```

A free monad "instead forms composite computations from application of a functor" (wiwinwlh,
lines 8126-8127). Against the `join :: Monad m => m (m a) -> m a` of a monad it has `wrap ::
MonadFree f m => f (m a) -> m a` (lines 8129-8132).

An instruction set is a functor — `data Interaction x = Puts String x | Gets (Char -> x) |
Exit` — and `interp :: IOFree a -> IO a` collapses it into `IO` (`free_dsl.hs`). The Canon's
copy of the structure is `../laws/src/Canon/Free.hs`.

A warning about the mirror: in `free_impl.hs` (lines 8-12) the `Functor` instance's helper `go`
never applies `f` and has no clause for `Pure`. The Canon keeps the standard instance.

## Laws

`Free f` is a monad. Its three laws are green over a toy instruction functor with the three
shapes an instruction can have — no continuation, one, or two (`../laws/test/Canon/FreeMonad.hs`):

- `return a >>= k = k a`
- `m >>= return = m`
- `(m >>= k) >>= h = m >>= (\x -> k x >>= h)`

Tagless final has no law in `laws/`: it is a way of writing a signature, and each instance is
its own interpreter (wiwinwlh, lines 8847-8849).

## The trap

The free monad does not run the program; it holds it. `puts s = liftF $ Puts s ()` builds a
value (`free_dsl.hs`, lines 14-15) and nothing reaches the terminal until `interp` walks the
tree (lines 31-36).

Reading the word monad as effect is the mistake: what is built is a "pure description of the computation" (wiwinwlh, line 8142), and the effect belongs to the interpreter (line 8143).

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Can a program be built as a pure value, and stored, transformed or dropped before it runs?
- Is what it does a separate object, so that one description has several interpreters?
- Is an interpreter a fold over the description, like `iter`?
- Can the operations be an interface whose instances are the interpreters?
- The owner's kap mapping has no row for either concept: check whether one exists before writing
  any map (`~/Projects/fp-kb/notes/kap-abstractions.md`).

## Sources

- wiwinwlh, «Free Monads» — `../../official/wiwinwlh/tutorial.md` (lines 8115-8153); its sources `../../official/wiwinwlh/src/10-advanced-monads/free_impl.hs`, `../../official/wiwinwlh/src/10-advanced-monads/free_dsl.hs` and `../../official/wiwinwlh/src/10-advanced-monads/partiality.hs`
- wiwinwlh, «Final Interpreters» and «Finally Tagless» — `../../official/wiwinwlh/tutorial.md` (lines 8844-8868)
- wiwinwlh, «Effect Systems» — `../../official/wiwinwlh/tutorial.md` (lines 4796-4810)
- Typeclassopedia, § Monad → Laws — `../../official/typeclassopedia/typeclassopedia.md` (lines 593-611)
- Owner's note, not a mirror: `~/Projects/fp-kb/notes/kap-abstractions.md`
