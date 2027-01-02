# A random clear patch

**EE-447 · Extreme value theory**

> **On an n by n grid with cyclic rows and columns, place one mark in each row and each column. Rectangles use consecutive rows and consecutive columns, with area counted in cells. Choose the permutation uniformly and let Hₙ be the largest empty area. Is there a constant c > 0 such that for every real x, Pr(Hₙ/n − log n − 3 log log n ≤ x) tends to exp(−c exp(−x)), with natural logarithms?**

## An independence heuristic

Imagine a cloud of intensity $n$ on a continuous unit torus. An inclusion-maximal empty rectangle would typically have one supporting point along each side. A rough count for widths $u$ and heights $v$ gives a factor $n^4 u^2v^2 e^{-nuv}\,du\,dv$. Passing to $t=nuv$ and integrating over aspect ratios suggests an intensity proportional to

$$ n t^2\log(n/t)e^{-t}\,dt. $$

Balancing at order one suggests $\log n+3\log\log n$. Dependence between nearby rectangles and the exact permutation constraints could change this prediction.

## Scan the board backwards

For each starting row, begin with all rows included. Keep the occupied columns in a circular doubly linked list and remove the final row repeatedly. Each removal joins exactly two gaps, so the largest empty width can be updated in constant time. This yields an exact quadratic scan for each random sample.

## Further reading

[Fibonacci lattices have minimal dispersion on the two-dimensional torus](https://arxiv.org/abs/1905.03856) studies the continuous torus, where boundaries need a different area convention.

[Lean statements and supporting proofs](../Rooks/Gumbel.lean) · [Reproduce the experiments](../experiments/rooks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
