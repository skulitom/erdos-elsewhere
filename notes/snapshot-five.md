# Five clean frames

**EE-494 · Discrete tomography**

> **Two disjoint lists of n trajectories x+vt have integer starts and velocities, with the same n distinct velocities in each list. A clean match at time t means the two position multisets agree and have no repeated value. If n ≥ 1 and times 0,1,2,3,4 are all clean matches, must n ≥ 12?**

## Two copies with the roles exchanged

Use the two six-particle motions $A,B$ in [EE-493](snapshot-bonus.md). Write $T$ for adding $40(t-4)$ to every trajectory in a list. Compare

$$A\cup T(B)\quad\hbox{and}\quad B\cup T(A).$$

At times zero to three the shifted layer is far away from the unshifted one. Within each layer the two pictures agree. At time four both lists show $A(4)\cup B(4)$, and the two parts have no point in common. Speeds in the new layer have increased by forty.

## A lower bound

For one trajectory in the first list, its parallel trajectory in the other list cannot meet it. Each of the five photographs therefore needs a different one of the other $n-1$ trajectories, giving $n\ge 6$. At six, all the available matching edges must be used. The linear test from the preceding problem excludes every such pattern.

## Further reading

[Dynamic Discrete Tomography](https://arxiv.org/abs/1712.04217) studies recovery of motion from discrete observations. Here the observations are unlabeled positions on a line.

[The smallest sets of points not determined by their X-rays](https://arxiv.org/abs/1406.0781) studies extremal ambiguities of point projections. Both the allowed directions and the multiplicities matter here.

[Lean statements and supporting proofs](../Snapshots/Five.lean) · [Reproduce the experiments](../experiments/snapshots.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
