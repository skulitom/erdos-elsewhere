# How many ratios cover every comparison?

**EE-330 · Extremal combinatorics**

> **Take positive integers a,b,c,d with d+2 ≤ b, b+2 ≤ a ≤ 2b, a+4 ≤ c, a² ≤ bc and ad ≤ b². For c ≤ N form all closed intervals [a/b,min(c/a,b/d,2)]. Is the minimum number of rational points meeting every interval bounded above and below by positive constants times N^(3/2) for all large N?**

## A menu of possible helpers

Each point is the ratio of the two entries of a catalyst in [EE-329](small-catalyst.md). With $N=13$ the intervals include

$$[9/7,7/5],\quad[8/5,13/8],\quad[7/4,13/7],\quad[2,2].$$

These are disjoint. Four points also suffice by the search below.

## An exact greedy calculation

For fixed $a,b$, retain only $c=\max(a+4,\lceil a^2/b\rceil)$ and $d=\min(b-2,\lfloor b^2/a\rfloor)$ when feasible. Their interval lies in every other interval for that $a,b$. Sort by right endpoint. Each time the last chosen point misses an interval, choose its right endpoint. The intervals that force new points are pairwise disjoint, which proves optimality.

Dividing the computed sizes by $N^{3/2}$ gives approximately $0.189,0.196,0.203,0.208$ as $N$ doubles from 100 to 800. One possible route is to group the forcing intervals by length, paying particular attention to widths around $N^{-3/2}$.

## Further reading

[Bounds on Entanglement Catalysts](https://arxiv.org/abs/1811.01481) studies restrictions on auxiliary vectors in catalytic majorization.

[Lean statements and supporting proofs](../Catalysts/Menu.lean) · [Reproduce the experiments](../experiments/catalysts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
