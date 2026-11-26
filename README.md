# haskell-kb — the Canon

Haskell is the **source of the concepts** of the owner's denotational engine. This repo holds, one note
per concept, what each idea denotes, its Haskell type, its laws and its trap — every claim pointing at
a mirrored manual. The per-language equivalents (Kotlin, Nushell, TypeScript) live in each language's
own KB as `canon-map.md`; this repo never leaves Haskell except to say what is missing elsewhere.

The plan it belongs to: `zcode-bot-kotlin/docs/plan-denotational-engine.md` (phases P1 and P2).

## Layout

| Path | What it is |
|---|---|
| `concepts/<id>.md` | One note per concept, written from `concepts/_TEMPLATE.md` |
| `concepts/INDEX.md` | The 25 concepts in learning order, with their sources |
| `laws/` | The Canon made executable: every law is a QuickCheck property; `cabal test` is the oracle |
| `SOURCES.md` | The mirrors under `../official/`, their commit and their license |

## Maintenance law (mirrors `nushell-kb` and `kotlin-kb`)

1. A note states only what a mirrored source supports. Every claim cites a path into the mirror,
   relative to the note: `../../official/<mirror>/<path>`. Where the mirrors are silent, the note says
   so and cites the bibliography instead — never a guess. A quotation is the source's own words: a
   change is marked with brackets (`suppl[ies]`), an omission with `...` — or the quote marks come off.
2. A law appears in a note only if it is a passing property in `laws/`. Run `cabal test` in `laws/`
   before writing a law; a red test means the note is wrong, not the compiler.
3. English always. One concept per file, at most 120 lines, the denotation in one sentence on top.
4. Commit and push after each batch of notes, then `agent-brain index`.
5. New traps, measured live, go to `nushell-kb/notes` only when they are about Nushell; a Haskell trap
   belongs in the concept's `## The trap` section.
6. Before every commit, `nu ~/Scripts/scripts/kb-check.nu concepts --mirror ../official` reports nothing
   but notes not written yet: it is the mechanical check of laws 1 and 3 — the template's shape, the
   line cap, every cited path on disk, every quotation on a line that names a mirror.
