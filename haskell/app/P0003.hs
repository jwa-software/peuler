-- Project Euler problem 3: the largest prime factor of 600851475143.
--
-- Declared Main rather than P0003 because this file is an executable entry
-- point named by main-is. GHC only requires a filename to match its module
-- name for modules that are imported.
module Main where

-- Int rather than Integer: the target is a little over 2^39, so it sits well
-- inside GHC's 64-bit Int, and Integer's arbitrary precision would cost
-- allocation for nothing. Integer becomes the right choice the moment a
-- problem's numbers can leave that range.
target :: Int
target = 600_851_475_143

-- Trial division that divides each factor out as soon as it is found. That is
-- what removes the need for a primality test, and it rests on two invariants,
-- neither of which is visible in the code:
--
--   * any d that divides m at this point is prime, because every smaller
--     factor has already been divided away;
--   * once d*d > m, the remaining m has no factor at or below its own square
--     root, so m is itself prime, and it is the largest factor left.
--
-- The first guard is therefore both the termination condition and the answer.
largestPrimeFactor :: Int -> Int
largestPrimeFactor n = go n 2
  where
    go m d
      | m < d * d = m
      | m `mod` d == 0 = go (m `div` d) d
      | otherwise = go m (d + 1)

main :: IO ()
main = print (largestPrimeFactor target)
