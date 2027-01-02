# Can one coordinate beat the whole cube?

**EE-593 · Metric concentration**

> **On {0,…,n−1}ᵈ assign each site a real number. Sites differing by at most one in every coordinate must have values within one of each other. For n ≥ 2 and d ≥ 1, is the variance at a uniformly chosen site always at most (n²−1)/12?**

## Why the search can use integers

Shift all values by the same uniform number in $[0,1)$ and take floors. The rounded values still change by at most one. Each original value is the expectation of its rounded version. Variance across sites is a convex function of the whole list, as seen by averaging squared pair differences. Some integer rounding therefore does at least as well.

## Why the search can sort

Sort every line in one coordinate increasingly. Consider two parallel lines at king distance at most one in the other coordinates. If $s>0$ entries on the first are at most $t$, at least $\min(n,s+1)$ on the second are at most $t+1$, since a nonempty subset of a path grows by at least one until it is full. These inequalities in both directions ensure the sorted lines still obey all king constraints.

Sorting in a new direction preserves the earlier monotonicities by monotonicity of order statistics. Finally translate so that the smallest value is zero.

The search builds the sorted array by slices. For each last slice and running sum, keep the largest sum of squares. A new entry is bounded above by one plus the entry a step back in every possible direction. It is bounded below by the already filled immediate predecessors.

## Further reading

[On the spread of random graphs](https://arxiv.org/abs/0902.1156) uses maximum variance of a Lipschitz function as a graph invariant. Here the graphs are deterministic and include diagonal moves.

[Lean statements and supporting proofs](../Kings/Cube.lean) · [Reproduce the experiments](../experiments/kings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
