# The cheapest insertion

**EE-220 · Greedy geometric growth**

> **Starting from (1,0),(0,1), repeatedly insert the sum of two consecutive vectors between them. Always minimize the immediate increase in the sum of absolute pairwise determinants. Is every resulting total at most 9/8 of the smallest total possible at the same size?**

## A local price

Weight every pair by the [absolute determinant](identical-frieze-bags.md) and call the sum at a vertex its load. The price of an insertion is the sum of the two parent loads. Indeed, for every old vertex the new determinant is the sum of the two old determinants in absolute value. There is no cancellation because the parents are consecutive. The same identity holds for either parent, counting its weight to itself as zero.

Apply the rule only to the gaps of the **linear** row. In particular, the last and first vertices do not offer a move together.

## A tie worth one

The first choices $0,1$ leave a choice at both next steps along a cheapest path. Compare the two lists below.

| Gaps | Totals, including the seed |
| --- | --- |
| 0 1 0 2 | 1, 3, 7, 14, 25 |
| 0 1 2 1 | 1, 3, 7, 14, 24 |

The search retains all cheapest moves and merges paths only if the ordered vector rows agree. Rotating the polygon would move the forbidden closing gap, which could change the future choices.

## Further reading

[Subpolygons in Conway–Coxeter frieze patterns](https://arxiv.org/abs/2003.14208) uses weights on polygon edges and diagonals satisfying Ptolemy relations.

[Lean statements and supporting proofs](../Friezes/Greedy.lean) · [Reproduce the experiments](../experiments/friezes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
