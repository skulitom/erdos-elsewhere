# A polynomial cast

**EE-495 · Extremal geometry**

> **Two disjoint lists of n trajectories x+vt have integer starts and velocities, with the same n distinct velocities in each list. A clean match at time t means the two position multisets agree and have no repeated value. Is there an absolute positive integer C such that for every k ≥ 2 some 1 ≤ n ≤ k^C permits clean matches at all times 0,…,k−1?**

## Preserve a future reserve

Fix the final horizon $k$. Begin with the constant trajectories zero and one. At stage $j$ the two lists match cleanly at the earlier frames. At every remaining time up to $k-1$ require **all** positions in the union to be different.

Choose $D$ larger than the current range of speeds and all position spans at the recorded times. Add $D(t-j)$ to form a shifted copy. Append the shifted second list to the first, and the shifted first list to the second. At time $j$ both pictures now contain the complete old union. At every other recorded time the two layers are disjoint. Thus future frames still have the needed reserve.

## Where the size goes

Every round doubles the number of trajectories. The special construction in [EE-494](snapshot-five.md) saves a constant factor for five frames. Beating the exponential rate altogether would require exploiting many directions simultaneously. In the plane of pairs $(x,v)$, each matching imposes equality of projections along one direction, with the velocity list supplying one more.

## Further reading

[The smallest sets of points not determined by their X-rays](https://arxiv.org/abs/1406.0781) studies extremal ambiguities of point projections. Both the allowed directions and the multiplicities matter here.

[Lean statements and supporting proofs](../Snapshots/Growth.lean) · [Reproduce the experiments](../experiments/snapshots.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
