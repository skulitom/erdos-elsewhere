# Where to put the red leaves

**EE-514 · Extremal tree shapes**

> **In a rooted full binary tree, four leaves form a team if their lowest common ancestor splits them two on each side. Color k of n leaves red, 0 ≤ k ≤ n, and count all incidences between red leaves and teams. Maximizing over both tree and coloring, can one always win by arranging the smaller child first at every fork, breaking ties freely, and painting the first k leaves in this order?**

## The split is a decision too

For eight leaves, mark three. A fully even tree scores $3\cdot19=57$. A three against five split scores $3\cdot20=60$ when the entire smaller side is red. The rest of the leaves do worse, as [EE-513](quartet-bottom.md) shows.

For ten leaves, mark five. Split four against six and halve the subtrees. The four left leaves each score $1+3\binom62=46$. A right leaf scores $6+5\binom42=36$. The total for the red leaves is $4\cdot46+36=220$. Forcing all five onto one side of a five against five split gives only 212.

## Two ways to search

For $a+b=n$ and $j$ reds on the left, the contributions from teams at the root are

$$j(a-1)\binom b2+(k-j)(b-1)\binom a2.$$

Add the best two smaller scores. An unrestricted search tries every $j$ with $0\le j\le a$ and $0\le k-j\le b$. The proposed rule tries only $j=\min(a,k)$ when $a\le b$.

The rule can lose at a *fixed* split. At five against five with five red leaves, sharing the marks gives 214. The freedom to choose a different tree is essential.

## Further reading

[Inducibility in binary trees and crossings in random tanglegrams](https://arxiv.org/abs/1601.07149) counts occurrences of a fixed shape. Marking leaves changes the optimization even for four-leaf samples.

[Lean statements and supporting proofs](../Quartets/Top.lean) · [Reproduce the experiments](../experiments/quartets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
