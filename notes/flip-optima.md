# How many cheapest triangulations?

**EE-418 · Enumerative geometry**

> **In a labeled convex n-gon charge every diagonal the shorter boundary distance in sides. Count the triangulations of minimum total charge as M(n). Write n = 3h+s with h a power of two and 0 ≤ s < 3h. For n ≥ 4, is M(n) = n·binom(3h,s)/3, with n/2 subtracted just when n = 4h?**

## Grow the boundary

Start with the [symmetric skeleton](flip-strict.md) on $3h$ sides and replace $s$ of its sides by two-edge arcs with an ear. Choosing the new positions and marking a start on the final polygon suggests $n\binom{3h}{s}$ choices. Dividing by three forgets which corner of the central triangle was first.

The count is delicate when an entire arm of $h$ sides gets stretched. The new central diagonal then has span $2h$ in a $4h$-gon. Either of its incident triangles can serve as the center.

## Check by intervals

For a boundary path of $j$ sides, split its incident triangle at each possible $i$ between $1$ and $j-1$. Add the two optimal subcosts and include the cost of the closing chord, unless it is a boundary edge. Multiply counts for each split and sum them over all ties. This gives

| $n$ | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $M(n)$ | 14 | 36 | 60 | 50 | 22 | 4 | 52 | 308 |

## Further reading

[Triangulations and mesh generation](https://www.csun.edu/~ctoth/Handbook/chap29.pdf) surveys triangulations and local changes.

[Flip Graphs of Degree-Bounded (Pseudo-)Triangulations](https://arxiv.org/abs/0903.2184) studies flip connectivity with constraints on vertex degrees.

[Lean statements and supporting proofs](../Flips/Optima.lean) · [Reproduce the experiments](../experiments/flips.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
