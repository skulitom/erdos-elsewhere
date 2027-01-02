# How many gaps still fall short?

**EE-550 · Random permutations**

> **Choose uniformly among the single-cycle permutations p of 0,…,n−1 and join consecutive points (i,p(i)) by straight lines to obtain f. Let U count the integer unit intervals whose image under three iterations of f is smaller than [0,n−1]. Does E[U] − 8 log n approach a finite constant as n tends to infinity, with natural logarithms?**

## Two landmarks

Write $a<b$ for the preimages of the two endpoints, in spatial order. An interval fills the whole segment on the next step precisely when it contains both landmarks. Thus a gap with first image $[i,j]$ finishes by time three if the minimum of $p(i),\ldots,p(j)$ is at most $a$ and its maximum is at least $b$.

## A harmonic estimate

If $j-i=k$ is small compared with $n$, roughly two starting gaps have this length on average. In a model with independent uniform landmarks and $k+1$ fresh uniform points, write $X$ for the fraction of the unit interval missed by the range of the points. Its expectation is $2/(k+2)$. The chance of missing at least one of the two landmarks given the range is $2X-X^2$.

The resulting first-order contribution is about $8/k$. The same permutation supplies both the range and the landmarks in the actual model. Summing even a small bias over the length scales could affect the correction.

At size ten the exact mean is $1044268/362880$. The `--long` trials give sample means 39.082 at size 3,072 and about 53.05 at size 12,288. Rare cycles with many misses can move this average substantially.

## Further reading

[Combinatorial dynamics](https://www.scholarpedia.org/article/Combinatorial_dynamics) places the maps of cycles in context. Here the cycle itself is random.

[Lean statements and supporting proofs](../Intervals/Mean.lean) · [Reproduce the experiments](../experiments/intervals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
