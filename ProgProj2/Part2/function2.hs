-- Done by: Jimi Adegoroye
-- 10/06/2025
-- CSC 4510-01
-- ProgProj2/Part2/function2.hs
-- A tiny pure polynomial "library" with CLI.
-- Representation: Poly = [(coeff, power)] with no zero coeffs, sorted by power ascending.
-- Build: ghc -O2 function2.hs -o poly && ./poly

module Main where
import Data.List (sortBy, groupBy)
import Data.Function (on)

type Term = (Int, Int)   -- (coeff, power)
type Poly = [Term]

-- Normalize: sort by power, merge equal powers, drop zeros
normalize :: Poly -> Poly
normalize =
  let merge ts = [ (sum (map fst g), snd (head g)) | g <- groupBy ((==) `on` snd) ts ]
      dropZeros = filter (\(c,_) -> c /= 0)
  in dropZeros . merge . sortBy (compare `on` snd)

add :: Poly -> Poly -> Poly
add p q = normalize (p ++ q)

mul :: Poly -> Poly -> Poly
mul p q = normalize [ (c1*c2, n1+n2) | (c1,n1) <- p, (c2,n2) <- q ]

deriv :: Poly -> Poly
deriv = normalize . map d where
  d (c,n) | n <= 0    = (0,0)
          | otherwise = (c*n, n-1)

eval :: Poly -> Int -> Int
eval p x = sum [ c * (x ^ n) | (c,n) <- p ]

termStr :: Term -> String
termStr (c,0) = show c
termStr (1,1) = "x"
termStr (-1,1) = "-x"
termStr (c,1) = show c ++ "x"
termStr (1,n) = "x^" ++ show n
termStr (-1,n) = "-x^" ++ show n
termStr (c,n) = show c ++ "x^" ++ show n

pretty :: Poly -> String
pretty [] = "0"
pretty ts =
  let sorted = sortBy (compare `on` snd) ts
      pieces = map termStr sorted
      -- fix signs for display: "3x^2 + -1" -> "3x^2 - 1"
      fixSigns [] = []
      fixSigns (p:ps) = p : map (\s -> if take 1 s == "-" then "- " ++ drop 1 s else "+ " ++ s) ps
  in unwords (fixSigns pieces)

readPoly :: IO Poly
readPoly = do
  line <- getLine
  -- Accept Haskell-list format: [(3,2),(1,0)]
  let val = read line :: [(Int,Int)]
  return (normalize val)

main :: IO ()
main = do
  putStrLn "Enter polynomial p as Haskell list of (coeff,power), e.g. [(3,2),(1,0)]"
  p <- readPoly
  putStrLn "Enter polynomial q as Haskell list of (coeff,power)"
  q <- readPoly
  putStrLn $ "p = " ++ pretty p
  putStrLn $ "q = " ++ pretty q
  putStrLn $ "p + q = " ++ pretty (add p q)
  putStrLn $ "p * q = " ++ pretty (mul p q)
  putStrLn $ "d/dx p = " ++ pretty (deriv p)
  putStrLn "Evaluate p at x = ?"
  x <- readLn
  putStrLn $ "p(" ++ show x ++ ") = " ++ show (eval p x)