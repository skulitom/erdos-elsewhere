# How many arrows must disappear?

**EE-589 · Extremal linear algebra**

> **Start with arrows i → j for every 0 ≤ i < j < n. For integers 2 ≤ k ≤ n, is the minimum number of deletions making every ordered pair support an even number of directed paths of exactly k arrows equal to ⌈(n−k)/2⌉?**

## Almost a complete graph

Over the two-element field the adjacency matrix $A$ satisfies $A^k=0$ precisely when the requested parity condition holds. The number of missing entries strictly above the diagonal is the cost. A path from $i$ to $i+k$ has no room to skip a mark, so at least one of each $k$ consecutive nearest-neighbor arrows is missing.

There is a construction using $z=\lceil(n-k)/2\rceil$ deletions. Put $z$ disjoint consecutive pairs and $n-2z$ singletons in a row. Use singletons at both ends if two are available, otherwise put the one singleton at an end. Delete just the arrows inside pairs.

Each path visits different blocks. Its $k-1$ intermediate vertices cannot all belong to singletons, since at most $k-2$ singletons are internal blocks. Switching the first intermediate vertex in a paired block gives a fixed-point-free involution on paths between the chosen endpoints.

## How to check a partial diagram

Append a new column $v$ to the old strictly upper triangular matrix and a zero row below. The only new part of its $k$-th power that could be nonzero is $A^{k-1}v$. The experiment uses this test at every extension and also prunes by the unavoidable breaks in the remaining nearest-neighbor arrows.

## Further reading

[B-orbits of nilpotent order 2 and link patterns](https://arxiv.org/abs/math/0703371) studies strictly upper triangular matrices with square zero under triangular changes of basis. Here we keep the ordered coordinates fixed.

[Lean statements and supporting proofs](../Cancellations/Density.lean) · [Reproduce the experiments](../experiments/cancellations.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
