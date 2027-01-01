# The least visited square

**EE-309 · Statistical mechanics**

> **Choose uniformly from all subsets of an n by n grid with no two cells sharing a side, including the empty set. For every n ≥ 5, are the cells least likely to be chosen exactly the images of (1,2) under symmetries of the square, numbering from zero?**

## Past the first two boards

An occupied site excludes its horizontal and vertical neighbors. At side length three the four side midpoints have the smallest inclusion counts, 13 out of 63. At four the four innermost sites take over, at 278 out of 1,234. At five a new pattern appears. These are exact counts out of 55,447.

```text
17578 12744 14810 12744 17578
12744 13072 11810 13072 12744
14810 11810 13207 11810 14810
12744 13072 11810 13072 12744
17578 12744 14810 12744 17578
```

At five the orbit of $(1,2)$ has four sites. From six onward it has eight. The center can look like the most crowded place while sites much closer to the boundary are actually less likely to be occupied.

## Reuse both halves

Encode each row by a mask with no consecutive ones. For each possible row in position $i$, multiply the number of legal prefixes ending there by the number of legal suffixes starting there. Sum those products over masks containing bit $j$ to get the numerator for $(i,j)$. One forward pass and one backward pass supply all cells.

## Further reading

[Improved Mixing Condition on the Grid for Counting and Sampling Independent Sets](https://arxiv.org/abs/1105.0914) studies spatial mixing in the hard-core model on the square lattice.

[Lean statements and supporting proofs](../Exclusion/Quiet.lean) · [Reproduce the experiments](../experiments/exclusion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
