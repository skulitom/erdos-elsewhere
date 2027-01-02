# The last winning square

**EE-541 · Discrete shape optimization**

> **A walker on the integer square lattice takes uniform independent steps to its four neighbors. For a finite set S let T(S) be the sum over starts in S of the expected number of steps until first leaving S, including the exit step. Among all sets of m² sites, does the m by m square maximize T exactly when 1 ≤ m ≤ 6, for positive integer m?**

## An edge can be worth less than two neighbors

Remove the four corners of a seven by seven square. Put those four sites in a consecutive row just beyond one side, as close to centered as possible. This costs one internal edge in total. It also raises $T$ from $37237/68$ to about $549.27$.

Write $u(p)$ for a single starting time and extend it by zero. First-step conditioning gives

$$4u(p)=4+\sum_{q\sim p}u(q),\qquad p\in S.$$

The experiment solves these equations with integers and verifies the resulting vector at every site. [EE-542](torsion-survival.md) breaks the change into contributions from walks of each length.

## A smaller search

For a partition of $m^2$, place the rows in order $0,1,-1,2,-2,\ldots$ and fill each from the same list of column labels. At $m=6$ there are 9,005 cases up to transposing the partition. The square wins this entire search.

One route to a reduction is to maximize $8\sum u-u^\top(4I-A)u$ over nonnegative functions supported on at most $m^2$ sites, with $A$ the lattice adjacency matrix. The optimal value for a fixed domain is $4T$. Try rearranging each row of values to raise the neighbor products, then doing the same for columns. The computation itself only compares the specified centered shapes.

## Further reading

[Torsional rigidity in random walk spaces](https://arxiv.org/abs/2302.14351) develops the exit-time functional for random walks.

[Discrete Schwarz rearrangement in lattice graphs](https://arxiv.org/abs/2209.01003) discusses rearrangement on lattices and some subtleties of the discrete setting.

[Lean statements and supporting proofs](../Torsion/Square.lean) · [Reproduce the experiments](../experiments/torsion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
