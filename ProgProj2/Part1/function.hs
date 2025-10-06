-- Done by: Jimi Adegoroye
-- 10/06/2025
-- CSC 4510-01
-- ProgProj2/Part1/function.hs
-- List statistics in pure Haskell.
-- Reads one line of space-separated integers and prints sum, mean, median, and unique-sorted list.
-- Build: ghc -O2 function.hs -o app && ./app

module Main where
import Data.List (sort, group)

mean :: [Int] -> Double
mean xs = fromIntegral (sum xs) / fromIntegral (length xs)

median :: [Int] -> Double
median xs
  | null xs   = 0
  | odd n     = fromIntegral (s !! (n `div` 2))
  | otherwise = ((fromIntegral (s !! (n `div` 2 - 1)) + fromIntegral (s !! (n `div` 2))) / 2)
  where s = sort xs
        n = length s

uniqSorted :: [Int] -> [Int]
uniqSorted = map head . group . sort

main :: IO ()
main = do
  putStrLn "Enter integers (space-separated):"
  xs <- map read . words <$> getLine
  putStrLn $ "Sum: " ++ show (sum xs)
  putStrLn $ "Mean: " ++ show (mean xs)
  putStrLn $ "Median: " ++ show (median xs)
  putStrLn $ "Unique sorted: " ++ show (uniqSorted xs)
