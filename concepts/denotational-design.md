# Denotational design — `denotational-design`

> **Denotes.** Choosing first what each type means, mathematically, and only then the equations and the code that compute that meaning.

**Tier:** 3 · **Book ficha:** `B25` · **Law runs:** — (no executable law: a design method has no single equation; its outcome is every law in `laws/`)

## The problem it solves

"Software design is the posing of tasteful algebra problems; software implementation is the correct solution of those problems" (Conal Elliott, quoted in the owner's note).

Two `Functor` instances can share a signature and mean different things. The Typeclassopedia's
evil instance (lines 157-163) typechecks, and "Any Haskeller worth their salt would reject this code as a gruesome abomination" (line 165).

What rejects it is not the compiler but a meaning: with the functor laws, `fmap` "does not change the *structure* of a container, only the elements" (Typeclassopedia, line 151).
Denotational design makes that meaning the first thing written.

## In Haskell

The method, as the owner's note distils it from Elliott's LambdaJam 2015 talk:

1. **Form first** — the API's shape before any implementation.
2. **Choose the denotation** — what each type MEANS, mathematically, stripped of implementation
   bias. Precise + adequate.
3. **Specify by equations** — each operation as a semantic equation.
4. **The homomorphism principle** — the meaning of the whole follows from the meanings of the
   parts. A failing law is a design signal: redesign the denotation, never patch the code.
5. **Derive the implementation** from the semantics.

The method itself is **not covered by the mirrored manuals** — bibliography: Elliott,
*Denotational design* (LambdaJam 2015). Its pieces are in them.

A meaning stated before the class: "A monoid is when you have an associative binary function and a value which acts as an identity with respect to that function" (LYAH, line 1490) — and only
then the class (line 1498).

Equations as the definition: the functor laws "are part of the definition of a mathematical functor" (Typeclassopedia, line 144).

Types read first: "the patient student of type signatures will uncover many profound secrets"
(Typeclassopedia, line 33).

## Laws

The homomorphism principle, in equations the Canon runs — all green (`../laws/README.md`):

- `fmap g (fmap h x) = fmap (g . h) x` — the meaning of a composed map is the composition of the meanings
- `foldr f z (map g xs) = foldr (f . g) z xs` — a map then a fold is one fold
- `foldMap f x = foldMap id (runIdentity (traverse (Identity . f) x))` — folding is a traversal that only writes
- `m >>= (\x -> k x >>= h) = (m >>= k) >>= h` — sequencing is associative

In the Canon the method is a rule: every note opens with one **Denotes** sentence, and a law may
be written only if it is green.

## The trap

Implementing first and naming the meaning afterwards. The smallest example is the evil instance:

```haskell
fmap _ [] = []                                      -- Typeclassopedia, lines 159-162
fmap g (x:xs) = g x : g x : fmap g xs
```

It satisfies the signature and fails `fmap id = id` (`fmap id [1]` is `[1,1]`): the failing law
is the signal that no denotation was chosen.

The second trap is patching. Step 4 of the method says to redesign the denotation and never
patch the code.

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Is the meaning of a type written down, as one sentence, before the code exists?
- Are operations specified as equations that can be tested?
- Does a failing law trigger a redesign of the meaning, or a patch of the code?
- Do the standard abstractions come with their equations, or only with their signatures?

## Sources

- Owner's note, not a mirror: `~/Projects/fp-kb/notes/denotational-ladder.md` (the method and the Elliott quotation)
- Typeclassopedia, Introduction and § Functor → Laws — `../../official/typeclassopedia/typeclassopedia.md` (lines 28-34 and 142-167)
- LYAH, «Functors, applicative functors and monoids», § Monoids — `../../official/lyah/source_md/functors-applicative-functors-and-monoids.md` (lines 1432-1500)
- LYAH, «A fistful of monads», § Monad laws — `../../official/lyah/source_md/a-fistful-of-monads.md` (lines 1155-1162)
