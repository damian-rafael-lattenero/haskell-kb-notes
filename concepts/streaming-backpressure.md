# Streaming and backpressure — `streaming-backpressure`

> **Denotes.** Processing a sequence in bounded memory by consuming each element as it is produced, so that a slow consumer holds the producer back instead of data piling up.

**Tier:** 3 · **Book ficha:** `B24` · **Law runs:** — (no executable law: the mirrors give the signatures of pipes and conduits, but no equation to turn into a property)

## The problem it solves

Reading input with the Prelude tools puts all of it in memory before any work starts: they
"require us to manifest large amounts of data in memory all at once before we can even begin computation" (wiwinwlh, lines 12692-12694).

Lazy IO looks like the way out and costs reasoning: "this method ties the ordering of IO effects to evaluation order which is difficult to reason about in the large" (wiwinwlh, lines
12701-12703).

With it "we can construct a degenerate case" (wiwinwlh, lines 12705-12706) where computations
the monad laws call identical are not.

So what is needed is a system to "guarantee deterministic resource handling with constant memory usage" (wiwinwlh, lines 12711-12713).

## In Haskell

The mirror gives the vocabulary of the two libraries that solved it:

```haskell
-- pipes                                          -- wiwinwlh, lines 12718-12728
await     :: Monad m => Pipe a y m a
yield     :: Monad m => a -> Pipe x a m ()
(>->)     :: Monad m => Pipe a b m r -> Pipe b c m r -> Pipe a c m r
runEffect :: Monad m => Effect m r -> m r

-- conduit                                       -- wiwinwlh, lines 12786-12794
await      :: Monad m => ConduitM i o m (Maybe i)
yield      :: Monad m => o -> ConduitM i o m ()
runConduit :: Monad m => ConduitT () Void m r -> m r
(.|)       :: Monad m => ConduitM a b m () -> ConduitM b c m r -> ConduitM a c m r
```

Both libraries "solved this problem using different ( though largely equivalent ) approaches"
(wiwinwlh, lines 12712-12713).

The word backpressure does not appear in the mirrored manuals (no hit in wiwinwlh's
`tutorial.md` nor in the Typeclassopedia). What they state is the goal: constant memory and
deterministic resource handling.

## Laws

No law runs, and none is in the mirrors. **Not covered by the mirrored manuals** — bibliography:
the category laws of `(>->)` in Gonzalez, *Pipes: a tutorial and user guide*, where `cat` is a
left and right identity and composition is associative:

- `cat >-> p = p`
- `p >-> cat = p`
- `(p >-> q) >-> r = p >-> (q >-> r)`

These three come from the bibliography and are not verified in `laws/`.

## The trap

Streaming is not a lazy list. With lazy IO the order of effects follows evaluation, "which is difficult to reason about in the large" (wiwinwlh, lines 12701-12703); the manual's degenerate
case is `../../official/wiwinwlh/src/25-streaming/lazyio.hs`.

In pipes and conduits the order belongs to a protocol with two verbs, `await` and `yield`, and
a composition operator — visible in the signatures above.

The two libraries differ on one point worth noticing: conduit's `await` returns a `Maybe i`, so
that no more input is a value, while the pipes `await` of the mirror returns the element.

## What other languages lack

P2 seeds, to be checked there — none of them is a claim:
- Is there constant-memory composition with deterministic resource handling?
- Is no more input a value in the type, or an exception?
- Is the pull protocol (await and yield) explicit, or hidden behind an eager collection?
- Is the composition operator lawful, and is the law tested?
- The owner's rule 2 makes backpressure a named value at every stage, with named strategies
  (`~/Projects/fp-kb/notes/concurrency-reactive.md`); which combinator of pipes or conduit each
  strategy corresponds to is for P2 to write.

## Sources

- wiwinwlh, «Streaming», «Lazy IO», «Pipes» and «Conduits» — `../../official/wiwinwlh/tutorial.md` (lines 12686-12728 and 12783-12795)
- Owner's note, not a mirror: `~/Projects/fp-kb/notes/concurrency-reactive.md` (rule 2)
- Not covered by the mirrored manuals — bibliography: Gonzalez, *Pipes: a tutorial and user guide*; Snoyman, *conduit* (the "Streaming Data" chapter of the Yesod book)
