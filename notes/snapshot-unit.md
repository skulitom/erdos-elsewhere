# Move every start one step

**EE-496 · Additive combinatorics**

> **For each velocity v = 0,…,n−1 choose two integer starts xᵥ and yᵥ with |xᵥ−yᵥ| = 1. Within each list the starts are distinct. If the position multisets {xᵥ+tv} and {yᵥ+tv} agree at all integer times t = 0,…,k−1, allowing collisions after time zero, must n ≥ 2^k for all n,k ≥ 1?**

## Toggle a bit

Write $v=\sum_{j=0}^{k-1}2^j b_j$ and let $e$ be the parity of the bit sum. Set

$$B_v=-\sum_j j2^j b_j,\qquad x_v=B_v+e,\quad y_v=B_v+1-e.$$

Toggling bit $t$ preserves $B_v+tv$ and exchanges the two parities. It pairs the pictures at time $t$. For $j\ge 1$ each weight $j2^j$ exceeds the sum of the earlier ones. Thus $B_v$ identifies every bit except the lowest. Its evenness and the additional parity bit give distinct starts.

## A necessary moment test

For $1\le d\le k$ the difference between the two sums of $d$th powers of positions is a polynomial in time of degree at most $d-1$, since the speed terms cancel. It vanishes at $k$ times. Its coefficient of degree $d-1$ gives

$$\sum_v (x_v-y_v)v^{d-1}=0.$$

These are constraints on the signs alone. The lower coefficients must also vanish and depend on the actual positions. The question asks for a lower bound using the full matching requirement.

## Further reading

[Dynamic Discrete Tomography](https://arxiv.org/abs/1712.04217) studies recovery of motion from discrete observations. Here the observations are unlabeled positions on a line.

[Littlewood Polynomials, Spectral-Null Codes, and Equipowerful Partitions](https://arxiv.org/abs/1912.03491) studies the equal-power conditions that also arise as necessary conditions here.

[Lean statements and supporting proofs](../Snapshots/Shifts.lean) · [Reproduce the experiments](../experiments/snapshots.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
