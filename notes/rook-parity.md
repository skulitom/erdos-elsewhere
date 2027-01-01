# Do even and odd sets almost cancel?

**EE-312 · Signed enumeration**

> **Forbid one cell in every row and every column of an n by n grid. Among subsets of the remaining cells with no two sharing a side, let E count even sizes including zero and O odd sizes. Is |E−O| ≤ 2^n for every forbidden pattern and every n ≥ 1?**

## Same boards, a new weight

Keep the holes from [EE-311](rook-cracks.md). Multiply each row transition by $(-1)^b$ for $b$ occupied sites on the incoming row. The resulting partition sum is $E-O$. On a three by three board a straight diagonal gives 25 sets with difference one. The shifted diagonal $(2,0,1)$ gives 26 with exact cancellation.

## Sum out a color

Choose occupied black sites first on a checkerboard coloring. The available white sites that remain unblocked are mutually nonadjacent. Their signed sum is $(1-1)^s$ if $s$ of them are available. So the only black sets that survive must touch every usable white site. These survivors still enter with alternating signs.

This reduction does not use the rook condition. Exploiting one hole per row and per column to keep the signed remainder small is the challenge. For $n=8$ a pattern with absolute difference three is $(3,5,2,0,6,1,4,7)$ in zero-based columns.

## Further reading

[Hard squares with negative activity](https://arxiv.org/abs/cond-mat/0408497) studies the lattice partition function at activity minus one.

[On the independence complex of square grids](https://arxiv.org/abs/math/0701890) connects signed enumeration on grid regions to topology.

[Lean statements and supporting proofs](../Exclusion/Balance.lean) · [Reproduce the experiments](../experiments/exclusion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
