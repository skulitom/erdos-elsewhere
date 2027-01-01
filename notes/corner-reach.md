# Where does a corner make itself felt?

**EE-310 · Spatial correlations**

> **Take a uniformly random subset of an n by n grid with no side neighbors, including the empty set. Number rows and columns from zero. On the last row find any column j maximizing the absolute covariance of its occupancy indicator with the occupancy of (0,0). For all large n must j lie between c√n and C√n for some fixed positive c,C?**

## An indirect route

The site directly below the chosen corner has the shortest route to it on the bottom edge. Yet just inside the board more paths can contribute. Here are the first four absolute covariances divided by the one at column zero.

| Side | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 12 | 1 | 0.974 | 0.986 | 0.865 |
| 13 | 1 | 0.983 | 1.012 | 0.907 |
| 22 | 1 | 1.031 | 1.158 | 1.153 |
| 23 | 1 | 1.035 | 1.168 | 1.171 |

A transverse displacement $j$ over a longitudinal distance $n$ changes the straight-line distance by about $j^2/(2n)$ when $j$ is small compared with $n$. This suggests where distance could start competing with the boundary effect. It is only a scale heuristic.

## Avoid subtracting nearly equal probabilities

Write $Z$ for all configurations, $B$ for those with the corner, $A_j$ for those with the far site, and $D_j$ for those with both. Compare $|ZD_j-BA_j|$ using integers. The experiment transfers whole rows twice, with and without the corner pinned. Splitting the row masks on their highest bit allows a recursive transfer without a dense compatibility matrix.

## Further reading

[Improved Mixing Condition on the Grid for Counting and Sampling Independent Sets](https://arxiv.org/abs/1105.0914) studies spatial mixing in the hard-core model on the square lattice.

[Lean statements and supporting proofs](../Exclusion/Reach.lean) · [Reproduce the experiments](../experiments/exclusion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
