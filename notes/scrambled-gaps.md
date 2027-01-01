# Scramble the gaps

**EE-108 · Reconstruction of sequences**

> **Arrange 1 through r in a row, and record the sum of each nonempty contiguous block with multiplicity, forgetting block lengths and locations. For arbitrarily large r, can two permutations other than each other or their reverses give the same record?**

## Two orders of eight numbers

Try these rows.

$$ (5,6,2,3,7,1,4,8),\qquad (5,7,1,4,6,2,3,8). $$

Starting with a mark at zero, add a new mark at each partial sum. The pairwise distances between the resulting nine marks are exactly the 36 block sums.

| Block length | First row | Second row |
| --- | --- | --- |
| 4 | 13, 15, 16, 18, 20 | 13, 15, 17, 18, 19 |
| 5 | 17, 19, 23, 23 | 16, 20, 23, 23 |

The exchanges cancel when the lengths are forgotten. At each other length the two multisets already agree. Simply adding one to each number would shift the two rows of this table by different amounts and spoil the cancellation.

## A cheap preliminary test

A gap at position $j$ counting from one occurs in $j(r+1-j)$ block sums. Thus the weighted totals using these coefficients must agree. The largest proper block sum also tells us the smaller end entry. Neither test separates the two displayed rows.

The script enumerates permutations up to reversal. Lean compares the readings of the two cumulative lists and checks that the same increment applied to each gap has a length-dependent effect.

## Further reading

[Reconstructing Sets From Interpoint Distances](https://dodona.be/exercises/1441444585/media/Lemke2003.pdf) describes the reconstruction problem for points on a line and on a circle.

[Lean statements and supporting proofs](../Echoes/Shuffle.lean) · [Reproduce the experiments](../experiments/echoes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
