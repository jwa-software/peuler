-- Project Euler problem 2: sum the even-valued Fibonacci terms whose values do
-- not exceed four million.
--
-- The sequence is taken to start 1, 2, which is how the problem states it.
-- Starting 1, 1 instead would shift the indices without changing the sum, since
-- the extra leading term is odd.
module Main where

limit :: Int
limit = 4_000_000

-- The entire sequence, defined in terms of itself. This never terminates as a
-- value, and does not need to: laziness means a term is only computed once
-- something demands it, so takeWhile below builds exactly the prefix it needs
-- and stops.
--
-- drop 1 rather than tail. The two agree on every non-empty list and fibs is
-- never empty, but tail is partial and -Wall reports it (-Wx-partial): it would
-- leave a claim about fibs being non-empty that nothing in the code checks.
fibs :: [Int]
fibs = 1 : 2 : zipWith (+) fibs (drop 1 fibs)

-- Walks every term and filters, rather than exploiting the fact that every
-- third term is even and stepping the recurrence over the even terms alone,
-- e(n) = 4*e(n-1) + e(n-2). That form is faster but can no longer be read
-- against the problem statement, and there are only 32 terms below the bound.
solve :: Int -> Int
solve bound = sum (filter even (takeWhile (<= bound) fibs))

main :: IO ()
main = print (solve limit)
