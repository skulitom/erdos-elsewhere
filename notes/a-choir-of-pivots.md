# How many pivot traces?

**EE-214 · Enumeration in linear algebra**

> **Can one nonsingular n by n sign matrix have at least n^(c n) distinct sequences of absolute pivot values under complete pivoting, for an absolute c > 0 and arbitrarily large n? At each step any largest-magnitude entry is allowed.**

## A binary choice in four rows

Use the [elimination rule and five-row example](a-costly-tie.md). The two paths start at the same entry. After that common step the remaining four-by-four matrix $B$ has possible traces $2222$ and $2241$, using single digits for absolute pivot values.

Flip row and column signs before the first step so that the pivot row and column consist of ones. The update now has entries $0,-2$. This normalization preserves absolute pivot traces, because flipping a row or column sign simply flips the corresponding surviving signs after elimination.

## Copy the choice

Make a block diagonal matrix with $k$ copies of the normalized $B$. This can be the first update of a sign matrix of size $4k+1$. Border it by ones and add 1 to every interior entry before starting. Eliminate the border corner.

Process each block by choosing either $2222$ or $224$, saving the last 1 of each second choice until all blocks are processed. Every selected magnitude is globally maximal at its step. Updates in one block leave the others unchanged. The third symbol of each group determines whether to advance three or four positions, so the resulting $2^k$ traces are distinct.

There are at most $(n!)^2$ paths by choosing the row and column orders. The Lean inequality asks for a positive fraction of the exponent on the $n\log n$ scale, clearing the denominator of that fraction.

## Further reading

[Some new results on the maximum growth factor in Gaussian elimination](https://arxiv.org/abs/2303.04892) explores large peaks. Here different paths count only when their numerical traces differ.

[Lean statements and supporting proofs](../Pivots/Variety.lean) · [Reproduce the experiments](../experiments/pivots.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
