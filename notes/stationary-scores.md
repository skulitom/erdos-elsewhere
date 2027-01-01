# How many score vectors stay put?

**EE-256 · Tropical fixed points**

> **Use a strongly connected directed graph on n ≥ 7 vertices with no loops. Give the diagonal reward 2, the graph edges reward 1 and other entries 0. Update each score i to the maximum of reward(i,j) plus score j, then subtract the new minimum. Is the maximum possible number of fixed vectors with entries 0,1,2 and minimum zero exactly 3^(n−1)+1?**

## Only one forbidden pattern

The diagonal gives a score increment of two everywhere. At a vertex already labeled two no larger increment is possible, so every fixed vector must gain exactly two everywhere before normalization. This remains true if the largest label is smaller, by considering a vertex of maximum label. Thus a vector is fixed exactly when no edge points from a zero to a two.

## Two hubs

Use vertices $a,b$ and put $a\to v\to b$ for every other vertex $v$, with one return edge $b\to a$. Among assignments to the hubs, three give every intermediate vertex three choices, four give it two choices and one gives it just one. Subtract the $2^n$ assignments with no zero. This gives

$$3\cdot3^{n-2}+4\cdot2^{n-2}+1-2^n=3^{n-1}+1.$$

A directed cycle still wins at $n=6$. To search, delete edges as long as strong connectivity survives. Each deletion can only add fixed vectors. Minimal graphs can be built by starting from a directed cycle and adding paths between old vertices with new internal vertices, allowing the two endpoints to agree. Every intermediate stage must itself be minimal, since a redundant edge stays redundant.

## Further reading

[Generalizations of Bounds on the Index of Convergence to Weighted Digraphs](https://arxiv.org/abs/1307.3716) studies optimal walks at growing lengths in weighted digraphs.

[Lean statements and supporting proofs](../Tropics/Fixed.lean) · [Reproduce the experiments](../experiments/tropics.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
