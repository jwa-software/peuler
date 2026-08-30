-- Project Euler problem 4: the largest palindrome that is the product of two
-- three-digit numbers.
--
-- Declared Main rather than P0004 because this file is an executable entry
-- point named by main-is. GHC only requires a filename to match its module
-- name for modules that are imported.
module Main where

minFactor, maxFactor :: Int
minFactor = 100
maxFactor = 999

-- Being a palindrome is a property of how a number is written, not of the
-- number itself, so there is no arithmetic test to reach for. Going out to the
-- decimal representation and comparing it with its own reverse says exactly
-- that, and reads the way the problem states it.
--
-- The price is a String per candidate, and String is [Char], so that is a cons
-- cell per digit. It does not matter at this size, and it is the first thing to
-- replace if the range ever grows.
isPalindrome :: Int -> Bool
isPalindrome n = digits == reverse digits
  where
    digits = show n

-- Every pair is enumerated and the largest qualifying product kept. The
-- tempting shortcut, counting down from the top and stopping at the first
-- palindrome found, is wrong: a descending outer loop does not produce
-- descending products, and 999 * 100 = 99900 is reached long before
-- 500 * 500 = 250000.
--
-- b starts at a rather than at lo, which discards the half of the pairs that
-- would only repeat a product already seen.
--
-- Deliberately not used: every palindrome with an even number of digits is
-- divisible by 11, so one of the two factors would have to be a multiple of 11
-- and the search would shrink elevenfold. At 405450 candidates that buys
-- nothing, and it would put a step of reasoning into the code that the problem
-- statement does not contain.
--
-- The bounds are arguments rather than baked in, which is what makes this
-- checkable: the problem supplies its own worked example for two-digit factors,
-- so solve 10 99 has a known answer of 9009.
solve :: Int -> Int -> Int
solve lo hi = maximum [p | a <- [lo .. hi], b <- [a .. hi], let p = a * b, isPalindrome p]

main :: IO ()
main = print (solve minFactor maxFactor)
