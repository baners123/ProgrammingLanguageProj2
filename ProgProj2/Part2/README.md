# prog2 — Haskell polynomials

## Build & run
```bash
ghc -O2 function2.hs -o poly && ./poly

Example: 
p (format [(c,n)]):
[(3,2),(1,0)]
q (format [(c,n)]):
[(2,2),(4,1)]
p = 1 + 3x^2
q = 4x + 2x^2
p+q = 1 + 4x + 5x^2
p*q = 4x + 14x^3 + 2x^4
d/dx p = 6x
x ?
2
p(2) = 13
