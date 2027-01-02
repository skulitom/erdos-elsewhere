# Can five designs tie?

**EE-553 · Discrete potential theory**

> **Choose k distinct sites from the integers 0 through n, where 2 ≤ k ≤ n+1. Maximize the product of the distances over all unordered pairs of chosen sites. Are there always at most four maximizing subsets, counting reflected subsets separately when distinct?**

## Four ways to omit seven sites

The product is the absolute Vandermonde determinant. On the grid ending at 239 remove one row of this table, retaining all other sites.

| | | | | | | |
| --- | --- | --- | --- | --- | --- | --- |
| 99 | 106 | 113 | 119 | 125 | 132 | 140 |
| 99 | 106 | 113 | 119 | 126 | 132 | 140 |
| 99 | 107 | 113 | 120 | 126 | 133 | 140 |
| 99 | 107 | 114 | 120 | 126 | 133 | 140 |

All four products are equal and maximal. The experiment first works with the binomial weights in [EE-556](fekete-holes.md), then recomputes the products of the 27,028 distances on the retained sites for each nearby shift.

## Why a small search works

Take optimal increasing vectors $x,y$ on grids ending at $n-1,n$. Round their coordinatewise midpoint down and up. These rounded vectors are feasible on the respective grids. For each pair of coordinates, the two new distances have the same sum as the old ones and differ by at most one. Their product cannot decrease, and increases strictly if the old distances differed by at least two.

Both original vectors were optimal. Thus every pair of coordinate shifts $y_i-x_i$ differs by at most one. Since endpoints are mandatory, the shifts include zero and one. Each coordinate can only stay put or advance by one. This gives the binary search in the experiment.

For two winners on the same grid the endpoint shifts are both zero, so either all shifts are zero or one, or all are zero or minus one. That explains the $2^7+2^7-1$ local comparisons in the omitted-site calculation. It still leaves room for a long chain of ties.

## Further reading

[Geometric Weakly Admissible Meshes, Discrete Least Squares Approximations and Approximate Fekete Points](https://arxiv.org/abs/0902.0215) gives background on extracting interpolation nodes from meshes. Here the grid is one-dimensional and the products are compared exactly.

[Lean statements and supporting proofs](../Fekete/Ties.lean) · [Reproduce the experiments](../experiments/fekete.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
