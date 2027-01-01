# The rook clock

**EE-053 · Random permutations**

> **Place n lights on an n by n board, one per row and column. At each tick all dark cells with at least two lit edge neighbors turn on forever. Choose uniformly among the placements that eventually light the entire board. Does the expected number of ticks to completion, divided by n√n, tend to a finite positive limit?**

## Two squares that touch at a corner

Start with each seed in its own one-cell square. Whenever two occupied squares meet diagonally at a corner, replace them by their bounding square. They really can fill this square. The nearest missing corner cells each have a horizontal and a vertical neighbor already present. Further cells in the two missing rectangles follow in order of distance from the contact.

The squares always have disjoint row ranges and disjoint column ranges. Merging preserves this property because the two row intervals are consecutive, as are the column intervals. If no pair touches, the union is stable. An outside cell has at most one neighbor in any one square, and two from distinct squares would require a corner contact.

Thus the fillable permutations are exactly those recursively built by putting two smaller permutations in diagonally opposite blocks, in either order. These are the separable permutations. The script deduplicates the block decompositions before averaging. The actual clock is evaluated by synchronous updates on the original seeds.

## Why try this scale?

A merge of side lengths $a,b$ needs at most $a+b-1$ more ticks once both squares are full. Following the slower child gives an upper bound by summing the side lengths along a branch. This suggests studying trees with height on the order of $\sqrt n$. A bound along one branch can miss simultaneous progress already made elsewhere, so the scale of the mean remains a separate issue.

| Side | Fillable | Mean ticks | Longest |
| --- | --- | --- | --- |
| 4 | 22 | 4.818 | 6 |
| 6 | 394 | 10.325 | 15 |
| 8 | 8558 | 17.107 | 28 |
| 10 | 206098 | 24.956 | 45 |

The diagonal always fills, so conditioning makes sense. At every tick before completion at least one new cell switches on, proving the elementary time bound. Lean filters the full list of permutations directly. The experiment compares the two ways of listing the sample space through side seven.

## Further reading

[The Brownian limit of separable permutations](https://www-lipn.univ-paris13.fr/~bassino/publications/BrownianPermutation.pdf) studies the random permutations selected by this growth condition.

[Maximum percolation time in two-dimensional bootstrap percolation](https://arxiv.org/abs/1310.4457) studies the extreme time over general initial sets. The distribution here is restricted to permutation matrices.

[Lean statements and supporting proofs](../Glow/Rooks.lean) · [Reproduce the experiments](../experiments/glow.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
