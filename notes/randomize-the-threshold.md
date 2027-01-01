# A lottery of quotas

**EE-224 · Convex geometry of voting power**

> **Take n voters with weights 1,2,…,n. Draw an integer quota from 1 to the total weight independently of the uniform arrival order. Each voter must first reach the quota with probability exactly proportional to its weight. For all sufficiently large n, must the quota distribution use at least c n distinct values for some absolute c > 0?**

## A sparse exact lottery

For voters with weights 1 through 5 the total weight is 15. Count the [pivotal orders](pivots-by-the-prefix.md) among the 120 permutations.

| Quota | 1 | 2 | 3 | 4 | 5 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 24 | 24 | 24 | 24 | 24 |
| 7 | 4 | 14 | 24 | 34 | 44 |

Take one copy of the first row and four copies of the second. Divide by 600 and obtain exactly $(1,2,3,4,5)/15$. A single quota does not suffice.

## Why a finite search is exact

The uniform quota lottery gives the desired vector because each voter wins its weight in quotas in every order. The probability vectors lie in an affine hyperplane of dimension at most $n-1$. If a positive representation uses linearly dependent columns, the dependence has coefficients summing to zero. Move along it until a weight vanishes, leaving a shorter lottery with the same average. Thus a shortest representation has independent columns and at most $n$ terms.

Reversing the order identifies quotas $q$ and $T+1-q$. The experiment keeps the first half, including the middle when present, and tests independent column sets in increasing size with rational elimination. The Lean law uses a list of distinct quotas with strictly positive real weights.

## Further reading

[Manipulating the quota in weighted voting games](https://www.sciencedirect.com/science/article/pii/S0004370212000021) studies how quota changes affect voting power.

[Lean statements and supporting proofs](../Quotas/Support.lean) · [Reproduce the experiments](../experiments/quotas.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
