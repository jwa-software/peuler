# Haskell

Project Euler solutions in Haskell. One cabal package, one executable per problem.

## Prerequisites

GHC and cabal-install. The combination this package is known to build with is **GHC 9.10.3** and **cabal-install 3.16.1.0**, both installed through [ghcup](https://www.haskell.org/ghcup/). The constraint actually enforced at build time is the one in `peuler.cabal`: `base >= 4.20 && < 5`.

## Running a solution

From this directory:

```sh
cabal run p0001
```

The executable for a problem is named `p` followed by the problem number, zero-padded to four digits. Each one prints its answer and exits.

`cabal.project` pins the project root to this directory, so cabal resolves to this package whichever subdirectory you invoke it from. Build output lands in `dist-newstyle/` and is ignored by git.

## Adding a problem

Three steps, all required.

1. Write `app/P00NN.hs`, declaring `module Main where` and defining `main`. The file is capitalised because Haskell module names must be; the executable name stays lowercase.
2. Add a stanza to `peuler.cabal`:

   ```
   executable p00NN
       import:  solution
       main-is: P00NN.hs
   ```

   `import: solution` pulls the shared source directory, dependency, language edition and warning flags in from the `common solution` stanza, and has to be the first field. Cabal accepts no glob here, so a new source file is invisible to the build until its stanza exists.
3. Add or extend the row for that problem in the progress table in the repository root `README.md`. Nothing verifies this one, so it has to happen in the same commit or it will not happen at all.

## The language edition

`default-language` is `GHC2024`, which requires **GHC 9.10 or newer**. No extra constraint states that, because `base >= 4.20` already implies it - that is the `base` shipped with 9.10.

`GHC2024` turns on more than `GHC2021` does - `LambdaCase` is one example, where `GHC2021` rejects `\case` outright. Nothing in these solutions depends on the difference yet. The full list each edition enables is in the GHC user's guide, under [Controlling extensions](https://downloads.haskell.org/~ghc/9.10.3/docs/users_guide/exts/control.html).

Underscored numeric literals such as `4_000_000` work under **both** editions; `NumericUnderscores` is not what separates them.
