# The first hole under a bent beam

**EE-277 · Integer variational problems**

> **An integer profile h vanishes outside 1,…,n−1. Its area is the sum of its heights and its energy is the sum of (h(i−1)−2h(i)+h(i+1))² for 0 ≤ i ≤ n. Is there a constant C such that for every n ≥ 2, each integer A ≥ 0 with 3A + Cn ≤ n² occurs as the area of a nonnegative profile of energy at most six?**

## A gap just below the top

At span eight, the heights $1,2,3,4,3,2,1$ give area 16. The heights $1,3,4,4,3,2,1$ give 18 for the same price. The intervening area 17 is impossible at that price. The dynamic program records a set of areas at each height, slope and cost. Keeping just the largest area would miss the phenomenon.

## Why a third?

Write $c_i$ for the second difference at $i$. Summing with weights $1,i,i^2$ gives respectively $0,0,2A$. With six unit bends there must be three positive and three negative ones. If their common mean position is $u$, the positive triple has sum of squares at most $kn^2+(3u-kn)^2$, where $k=\lfloor 3u/n\rfloor$, by pushing entries to endpoints. The negative triple has sum of squares at least $3u^2$. The difference is convex on each of the three pieces and never exceeds $2n^2/3$.

A bend of magnitude two leaves room only for two opposite unit bends, giving at most $n^2/4$ in absolute area. Four unit bends yield the same bound by comparing two pairs of equal mean. How far from the upper edge do the arithmetic holes persist?

## Further reading

[Pinning and wetting transition for (1+1)-dimensional fields with Laplacian interaction](https://arxiv.org/abs/math/0703434) studies a probabilistic model using second differences and a wall. Here the heights are integers and we optimize a deterministic energy.

[Lean statements and supporting proofs](../Beams/Holes.lean) · [Reproduce the experiments](../experiments/beams.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
