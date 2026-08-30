# peuler

**P**roject **Euler**

Solutions to [Project Euler](https://projecteuler.net/) problems, written in several languages. The point is practice in the languages themselves rather than a complete solution set, so the same problem may appear more than once, solved differently, and no problem is guaranteed to appear in every language.

## Progress

| # | Problem | Solved in |
|:--|:--|:--|
| 0001 | Multiples of 3 or 5 | [Haskell](haskell/app/P0001.hs) |
| 0002 | Even Fibonacci numbers | [Haskell](haskell/app/P0002.hs) |
| 0003 | Largest prime factor | [Haskell](haskell/app/P0003.hs) |
| 0004 | Largest palindrome product | [Haskell](haskell/app/P0004.hs) |

This table is maintained by hand and nothing checks it, so a row belongs in the same commit as the solution it describes.

## Layout

Each top-level directory is one language.

A solution's filename is `p` followed by the problem number, zero-padded to four digits, with that language's own extension: `p0001.ml`, `p0001.rs`, `p0001.c`. The padding keeps the names in numeric order rather than the lexicographic one that puts `100` before `2`. The `p` prefix is there because several languages derive an identifier from the filename and will not accept one that starts with a digit. Haskell needs a capital on top of that, since its module names must begin with one, so its sources are `P0001.hs` while the executables they build stay `p0001`.

Problem input files live in a root `data/` directory, named by the problem they belong to, and are handed to a program as an argument rather than found relative to its source.

Build configuration stays inside the language directory that owns it, and the root holds none. Build tools work out their scope by scanning outward from a marker file, so a `Cargo.toml` or a `dune-project` sitting at the root would let one language's tooling wander through every other language's tree.

Organising by language rather than by problem number is what gives each language server a real project root to attach to, and with it completion, types and go-to-definition. Grouping by problem instead would leave every source file an orphan that its own tooling could not place. The cost is that comparing one problem across languages is a `find` rather than a directory listing.

## Running

Each language directory carries its own `README.md`, with the prerequisites for that language and the command to run a solution.
