# Packing teams of four

**EE-515 · Packing in binary trees**

> **In a rooted full binary tree, four leaves form a team if their lowest common ancestor splits them two on each side. Among n-leaf trees, is the number of unordered collections of k pairwise leaf-disjoint teams maximized by splitting as evenly as possible at every fork, for every n ≥ 1 and 0 ≤ 4k ≤ n?**

## Two ways to cover eight leaves

Start with a four against four split and split each side into two pairs. There is one way to take a whole team from each child. Alternatively, split the four leaves on each side into two pairs, in three ways on each side, then match the pairs across in two ways. Thus $1+3^2\cdot2=19$ packings cover all eight leaves.

With three against five the smaller side has no internal team. A crossing team uses two of its three leaves, so it cannot be covered. With two against six one can cover all eight in nine ways if the six split evenly.

## Combining packings

Pick $i$ teams inside the left subtree and $j$ inside the right. Say $a,b$ unused leaves remain. The number of ways to add $r$ crossing teams depends only on those two counts. Put $H_0=1$ and use

$$(r+1)H_{r+1}=H_r\binom{a-2r}2\binom{b-2r}2.$$

The new team is distinguished, explaining the factor on the left. Stop when one side has fewer than two leaves available. Sum over $i+j+r=k$. Replacing each child's counts by their separate upper bounds can only increase this sum. Maximizing over root splits now gives bounds for all $k$ simultaneously. Can one prove directly that the middle split wins?

## Further reading

[Inducibility in binary trees and crossings in random tanglegrams](https://arxiv.org/abs/1601.07149) gives background on the one-team problem. The disjointness requirement first matters at eight leaves.

[Lean statements and supporting proofs](../Quartets/Teams.lean) · [Reproduce the experiments](../experiments/quartets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
