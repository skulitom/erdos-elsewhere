# Which slice overtakes the other?

**EE-319 · Geometric tomography**

> **In [−1/2,1/2]^n consider normals with n distinct integer coordinates in 1,…,2n. Choose two such normals a,b of equal coordinate sum and equal Euclidean length. For nonnegative integers t compare section volumes at a·x = t/2 and b·x = t/2. Ignoring ties, can the leader change at most n−1 times for n ≥ 2?**

## A race with an exact tie

Take $a=(1,5,6,8)$ and $b=(2,3,7,8)$. Both sums are 20 and both squared lengths are 126. Hence the two planes being compared are always equally far from the center, and both profiles end at the same parameter.

| Integer $t$ | 0–2 | 3–7 | 8 | 9–13 | 14–19 |
|---|---|---|---|---|---|
| Larger section | $b$ | $a$ | equal | $b$ | $a$ |

At zero the difference of squared volumes is $-1171/22400$. At 14 it is only $263/268800$. The [truncated-power formula](wide-cube.md) avoids numerical decisions near ties.

## Counting changes

Group sorted normals by the two invariants, then compare profiles only within a group. A change is witnessed by retaining two successive nonzero signs that differ. Equivalently, $n$ changes would allow $n+1$ strictly increasing sample levels with alternating strict comparisons. This last formulation is the one used in Lean.

## Further reading

[Non-central sections of the simplex, the cross-polytope and the cube](https://arxiv.org/abs/2002.10743) studies the volumes of sections displaced from the center.

[Lean statements and supporting proofs](../Slices/Crossing.lean) · [Reproduce the experiments](../experiments/slices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
