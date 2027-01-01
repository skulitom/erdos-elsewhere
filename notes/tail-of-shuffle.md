# When the last columns stop changing

**EE-234 · Enumerative combinatorics**

> **Interleave A = (n+1,…,2n) and B = (1,…,n) in order, keeping the number of A cards at least that of B cards in every prefix. Regard the deck as a permutation from positions to labels. Let T(n,j) count decks with n−j cycles. For each j ≥ 1, is T(n+1,j) = T(n,j) for all n ≥ 3j, with strict increase from 3j−1 to 3j?**

## Look from the right

At $n=6$ the counts in order of increasing cycle count are $34,55,30,10,2,1$. The final entry is the deck with A entirely before B. Indeed every transposition must join an A label to a B label, and the increasing order within each packet then forces the pairing if all cycles have length two.

| $n$ | $T(n,1)$ | $T(n,2)$ | $T(n,3)$ |
| --- | --- | --- | --- |
| 6 | 2 | 10 | 30 |
| 7 | 2 | 10 | 38 |
| 8 | 2 | 10 | 43 |
| 9 | 2 | 10 | 44 |
| 10 | 2 | 10 | 44 |

## Why three?

Each cycle has length at least two. The budget in excess of two per cycle is $2n-2(n-j)=2j$, so at least $n-3j$ cycles must be transpositions. Deleting a pair and compressing the two packets suggests a recursion. A counting proof must address which pair to delete, where to put it back and whether the prefix condition survives.

## Further reading

[Applications of Symmetric Functions to Cycle and Subsequence Structure after Shuffles](https://arxiv.org/abs/math/0102176) develops cycle counts for related shuffling models.

[Lean statements and supporting proofs](../Riffles/Tail.lean) · [Reproduce the experiments](../experiments/riffles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
