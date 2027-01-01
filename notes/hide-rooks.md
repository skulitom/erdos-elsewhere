# How many can you hide?

**EE-031 · Permutation reconstruction**

> **A board has n rooks, one per row and column. You know the position of every rook and choose which ones to cover. A friend sees the uncovered rooks and the original counts on every diagonal of both slopes. For every sufficiently large n, can you always hide at least n^(3/5) rooks while leaving a unique completion?**

## A place to hide

Take an increasing subsequence of the column numbers in row order. Cover just those rooks. Remove the visible rooks' contributions from the scan. The largest remaining sum index must use both the largest remaining row and the largest remaining column. They therefore go together. Remove that rook and repeat. For a decreasing subsequence, reverse the column numbering.

At each rook record the lengths of the longest increasing and decreasing subsequences ending there. Two rooks cannot receive the same pair, since from the earlier one at least one subsequence extends. If both lengths are at most $k$, we have $n\le k^2$. This proves the square-root guarantee. Lean checks the key uniqueness step directly on the rows where a proposed completion differs.

## How many clue sheets exist?

If every board permits $k$ hidden rooks, choose one successful set of clues per board. There are $\binom nk$ choices of hidden rows and $n!/k!$ ways to fill the visible rows. Each of the two remaining diagonal histograms has at most $\binom{2n+k-1}{k}$ choices. No two boards can give the same successful clue sheet. Hence

$$
k!\le\binom nk\binom{2n+k-1}{k}^2,\qquad (k!)^4\le (9n^3)^k.
$$

The bound $k!\ge(k/e)^k$, obtained by comparing the sum of logarithms with its integral, gives the stated upper estimate.

## A different order of choices

For each board, group all rivals with the same two records. A visible set of rows succeeds exactly when it meets every set of rows on which a rival differs. Minimizing this hitting set *inside* each group and taking the worst board gives the guaranteed numbers hidden for sides 1 through 9.

```text
1  2  3  3  4  5  6  6  6
```

## Further reading

[On the X-rays of permutations](https://arxiv.org/abs/math/0506334) gives background on reconstruction from diagonal sums. The additional resource here is a deliberately chosen set of visible rooks.

[Lean statements and supporting proofs](../Shadows/Reveal.lean) · [Reproduce the experiments](../experiments/shadows.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
