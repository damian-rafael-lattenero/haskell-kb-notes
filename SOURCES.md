# Sources — the mirrors under `../official/`

Each mirror is a shallow clone of its upstream, pinned at the commit below. Update with
`git -C ../official/<name> pull --depth 1`, then run `nu ~/Scripts/scripts/kb-check.nu concepts --mirror ../official`:
every path cited in `concepts/` must still exist. Only works whose license allows a local mirror are listed; paid books are cited, never copied.

| Dir | Upstream | Commit | Date | License | Format |
|---|---|---|---|---|---|
| `lyah` | github.com/learnyouahaskell/learnyouahaskell.github.io (the up-to-date community fork of Miran Lipovača's *Learn You a Haskell for Great Good!*) | `1e60d10` | 2026-10-02 | CC BY-NC-SA 3.0 | `source_md/*.md`, 15 chapters |
| `typeclassopedia` | github.com/ehamberg/typeclassopedia-md (Brent Yorgey's *The Typeclassopedia*, markdown export) | `11a9f62` | 2025-06-12 | see the file header (HaskellWiki, permissive) | one `typeclassopedia.md` |
| `wiwinwlh` | github.com/sdiehl/wiwinwlh (Stephen Diehl, *What I Wish I Knew When Learning Haskell*) | `7d125ec` | 2025-09-13 | see `LICENSE`: text reserved for non-commercial use, code public domain | one `tutorial.md` (18,236 lines); `src/` holds the `.hs` sources |

Not mirrored, on purpose:

- *Real World Haskell* (O'Sullivan, Stewart, Goerzen; CC BY-SA) — the sources found are org-mode, not
  Markdown. Candidate if a Markdown source appears.
- *Haskell Programming from First Principles*, *Programming in Haskell* (Hutton) — paid; bibliography only.

The mirrors are NOT part of this git repo (they are their own clones, like `nushell-kb/official`).
