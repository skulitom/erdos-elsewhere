# A single round costs how many cells?

**EE-396 · Additive combinatorics and information**

> **A board lists possible cells (i,j) with 0 ≤ i,j < n. Three observers see i, j and i+j respectively. Each round, remove simultaneously every cell identified by at least one observer given the remaining board. Let T(n) be the largest number of cells that can all be identified in the very first round. Does (4n−1−T(n))/√n converge to a finite limit as n grows?**

## The clues nobody spends

Choose one singleton clue per cell. All chosen clues are different. Let $R,C,D$ be the sets of row, column and sum labels left unchosen. Their combined size is the deficit $\delta=4n-1-T(n)$ for an optimal board.

A cell assigned its sum cannot occupy a row or column assigned to any other cell. Thus its sum belongs to $R+C$. Likewise a chosen row lies in $D-C$ and a chosen column in $D-R$. Writing $r,c,d$ for the set sizes gives

$$ rc\ge2n-1-d,\qquad cd\ge n-r,\qquad rd\ge n-c. $$

If the scaled deficit has a finite limit, pass to a subsequence on which the three sizes divided by $\sqrt n$ converge to $x,y,z$. Then $xy\ge2$, $xz,yz\ge1$. If $u=\min(x,y)\le\sqrt2$, the sum is at least $u+3/u\ge5/\sqrt2$. Otherwise the bound $2u+1/u$ suffices.

## Five times the side of a smaller square

For $n=k^2$, $k\ge2$, reserve the following sets of clues.

- $R$ consists of the first and last $k$ row labels.
- $C$ consists of multiples of $k$ below $n$, together with $n-1$.
- $D$ consists of $k-1,2k-1,\ldots,n-1$ and the interval from $n-1$ to $n+k-2$.

Together these have size $5k$. The two end intervals in $R$ added to $C$ cover every sum. Subtracting $C$ from the upper interval of $D$ covers every row. Subtracting the first interval of $R$ from the progression in $D$ covers every column.

For each unreserved label choose one cell with its two other clues reserved. Each chosen cell now has a unique clue, so all $4n-1-5k$ disappear at once. This gives the upper bound of five on any limit. Compare the [several-round version](silence-fastest.md), where clues can be reused after other cells disappear.

## Further reading

[Dynamic Epistemic Logic](https://plato.stanford.edu/entries/dynamic-epistemic/) discusses public announcements and puzzles about what others know.

[Lean statements and supporting proofs](../Silence/Instant.lean) · [Reproduce the experiments](../experiments/silence.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
