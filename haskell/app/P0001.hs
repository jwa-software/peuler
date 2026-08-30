-- Project Euler problem 1: sum the natural numbers below 1000 that are
-- multiples of 3 or 5.
--
-- Declared Main rather than P0001 because this file is an executable entry
-- point named by main-is. GHC only requires a filename to match its module
-- name for modules that are imported.
module Main where

limit :: Int
limit = 1000

-- Enumerates the range and filters, rather than summing the arithmetic series
-- for 3 and 5 and subtracting the one for 15. The closed form is O(1) against
-- this O(n), but n is 1000, and this version can be checked by reading it
-- against the problem statement, which the closed form cannot.
--
-- The bound is exclusive: "below 1000" makes 999 the largest candidate.
solve :: Int -> Int
solve bound = sum [n | n <- [1 .. bound - 1], n `mod` 3 == 0 || n `mod` 5 == 0]

main :: IO ()
main = print (solve limit)
