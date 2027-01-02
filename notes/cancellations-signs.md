# One sign for each destination

**EE-591 · Signed path enumeration**

> **From all arrows i → j with 0 ≤ i < j < n delete exactly ⌈(n−k)/2⌉ for 2 ≤ k ≤ n. Suppose every ordered pair has an even number of paths of length k. Can we assign each vertex a sign ±1, give each remaining arrow the sign of its destination and make the sum of path products zero for every pair of endpoints at length k?**

## Four surviving paths

Take the six-vertex example. Between 0 and 5 the two intermediate vertices can be $(1,2),(1,4),(2,4),(3,4)$. With alternating signs the four products do not balance. With the displayed choice they are $+,-,-,+$. All other endpoint pairs balance too.

The common sign at the destination multiplies an entire sum. Only intermediate signs affect whether it is zero. Equivalently, starting from the zero-one adjacency matrix $A$, ask for a diagonal sign matrix $S$ such that $(AS)^k=0$ over the integers.

## Why restrict the number of deletions?

Without a density hypothesis, even path counts need not suffice. Put three middle vertices between one source and three sinks. Join the source to each middle vertex and join a different pair of middle vertices to each sink. Every two-step count is zero or two, but cancellation requires the three middle signs to be pairwise opposite.

The question uses the [proposed minimum deletion count](cancellations-density.md). The search assigns signs in order of destination, checking paths ending at each new vertex before proceeding.

## Further reading

[B-orbits of nilpotent order 2 and link patterns](https://arxiv.org/abs/math/0703371) studies strictly upper triangular matrices with square zero under triangular changes of basis. Here we keep the ordered coordinates fixed.

[Lean statements and supporting proofs](../Cancellations/Signs.lean) · [Reproduce the experiments](../experiments/cancellations.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
