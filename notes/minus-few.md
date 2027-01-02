# The fewest ways to fill in the pluses

**EE-538 · Matrix completion**

> **In an n by n matrix with entries 0, 1 and −1, require the nonzero entries in each row and column to alternate, beginning and ending with 1. Prescribe exactly k negative cells, with 2 ≤ k ≤ n−2. Among prescriptions admitting a completion, is the fewest possible number of completions (m²+m+1)m! for m = n−k−2?**

## Put two marks in opposite corners

Number rows and columns from zero. Start with minuses at $(1,1)$ and $(n-2,n-2)$. Four positive entries next to the outer edges are compulsory. To finish the two marked rows and columns, look at their other two intersections.

* Use both intersections. The $m=n-4$ middle rows and columns take an arbitrary permutation, giving $m!$ choices.
* Use just one. Choose which one, then one middle row and one middle column. This contributes $2m\cdot m!$.
* Use neither. The marked rows need distinct middle columns, and the marked columns need distinct middle rows. This gives $m(m-1)\cdot m!$.

An impossible case contributes zero. The total is $(m^2+m+1)m!$.

## Add marks without changing the count

Use $(1,1),\ldots,(k-1,k-1)$ and $(n-2,n-2)$. When the first two diagonal marks are consecutive, $(1,0)$ and $(0,1)$ are positive, so row and column zero are settled. The next mark forces positives at $(2,1)$ and $(1,2)$, since the outer row and column are taken. Removing row and column zero and changing the first minus to zero now gives a smaller instance. Its top row and left column are forced by the next mark, so the step reverses uniquely.

Repeat down to two marks. The challenge is the lower bound for an arbitrary feasible pattern. In particular, sharing a row might seem to constrain the choices more severely. [EE-540](minus-center.md) asks how far the other extreme is from this one.

## Further reading

[Completions of Alternating Sign Matrices](https://doi.org/10.1007/s00373-014-1409-1) examines completion with particular attention to bordered permutations. The question ranges over all feasible sets of the specified size.

[Lean statements and supporting proofs](../Minuses/Sparse.lean) · [Reproduce the experiments](../experiments/minuses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
