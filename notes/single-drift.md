# A single attracting region

**EE-337 · Markov chains**

> **Label m sites of a 2m-cycle + and m sites −. A walk steps clockwise with probability 2/3 at + and 1/3 at −, and otherwise steps counterclockwise. Let K be the mean number of steps to first hit a target when start and target are independent stationary draws, counting zero for a match. For every m ≥ 2 does one consecutive block of each sign minimize K?**

## Build an electrical ring

Read the signs as steps $+1,-1$ starting at height $m$. Give the edge leaving site $i$ clockwise conductance $c_i=2^{h_i}$, with $h_i$ the height immediately after reading that sign. The degree is $d_i=c_{i-1}+c_i$. Since the height returns to $m$, choosing an edge proportionally to conductance gives the prescribed transition probabilities everywhere, including the seam. The stationary weights are $d_i/(2C)$ for $C=\sum_i c_i$.

Write $L=2^{2m}$ and use integer resistance units $r_i=L/c_i$, with $R=\sum_i r_i$. If $s_{ij}$ is the sum on the clockwise arc from $i$ to $j$, the two parallel arcs have effective resistance $s_{ij}(R-s_{ij})/(LR)$. Combining the two hitting directions into a commute time gives

$$K=\frac{\sum_{i<j}d_i d_j s_{ij}(R-s_{ij})}{2CLR}.$$

Lean uses this integer numerator and denominator. The electrical interpretation is the bridge to the probabilistic formulation.

## A rare target

At $m=8$ one block per sign gives $K=5249/170$, about 30.88, while the largest mean round trip on the same ring takes 1,143 steps. The stationary target is unlikely to be near the boundary from which both arrows point away. [EE-338](double-drift.md) tries to make the average large.

## Further reading

[The Role of Kemeny’s Constant in Properties of Markov Chains](https://arxiv.org/abs/1208.4716) relates mean hitting times to resistance and Kemeny’s constant.

[The need for speed](https://arxiv.org/abs/1109.0832) studies how the placement of biased sites changes a walk on the integer line.

[Lean statements and supporting proofs](../Drifts/Basin.lean) · [Reproduce the experiments](../experiments/drifts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
