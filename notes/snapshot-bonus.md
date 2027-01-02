# A fifth picture for free

**EE-493 · Rigidity in tomography**

> **Two disjoint lists of n trajectories x+vt have integer starts and velocities, with the same n distinct velocities in each list. A clean match at time t means the two position multisets agree and have no repeated value. If n = 6 and there are clean matches at four distinct integer times, must the position multisets also agree at some other rational time?**

## The invisible frame

List the data in order of velocity.

```text
velocity       0   1   3   5   7   8
first starts  14   9  12   2   5   0
other starts  12  14   5   9   0   2
```

At each of times $0,1,2,3$ the sorted lists agree. At time $3/2$ double the coordinates to avoid fractions. Both lists become $19,21,24,28,31,33$. The two motions separate completely at time four.

## A finite test for fixed times

Index the two lists by their common velocities. The speed matching is then the identity. Every clean picture gives another permutation matching the two lists. No edge can be used twice since two different affine functions coincide at most once. Simultaneously relabeling the speeds lets the first permutation run through one representative per cycle type.

At the four consecutive times this leaves 18,240 matchings in the search. Each gives homogeneous linear equations for the starts and velocities. Translate the two coordinate origins to remove two free variables. Reject a family if any two velocities or any two positions within a sampled picture are identically equal. The surviving family has identical lists of linear forms at $3/2$, forcing agreement throughout it. For arbitrary times the coefficient matrix itself varies.

## Further reading

[Dynamic Discrete Tomography](https://arxiv.org/abs/1712.04217) studies recovery of motion from discrete observations. Here the observations are unlabeled positions on a line.

[The smallest sets of points not determined by their X-rays](https://arxiv.org/abs/1406.0781) studies extremal ambiguities of point projections. Both the allowed directions and the multiplicities matter here.

[Lean statements and supporting proofs](../Snapshots/Bonus.lean) · [Reproduce the experiments](../experiments/snapshots.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
