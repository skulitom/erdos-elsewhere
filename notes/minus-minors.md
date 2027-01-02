# What fails at order four?

**EE-537 · Refined enumeration**

> **In an n by n matrix with entries 0, 1 and −1, suppose the nonzero entries in every row and column alternate, starting and ending with 1. Let F(i,k) count such matrices with their top 1 in column i (from 0) and exactly k minus signs. For n ≥ 1, keep rows 0 ≤ i < n/2 of this array and columns k ≥ 0 in increasing order. Are all its minors of orders two and three nonnegative?**

## Which end of the row?

With zero minus signs every matrix is a permutation matrix, and every possible position of the top 1 occurs $(n-1)!$ times. A single minus sign breaks that tie. At size four, there is one such matrix with the top 1 on the left edge and seven with it one step in.

Reflection duplicates the distributions to the right of center. On the retained half, the $2\times2$ inequality says that the odds of a larger count of minuses against a smaller one should rise as the top 1 moves inward, whenever the odds are defined.

## Four is too many

At size eight take rows $0,1,2,3$ and columns $7,8,9,10$. Interlacing gives

$$\begin{pmatrix}
328&26&1&0\\
8308&1010&79&3\\
48571&9088&1067&81\\
98577&23641&3853&414
\end{pmatrix}.$$

The determinant is $-923457975$. Could there still be a cancellation argument that works with three rows?

## Counting without listing the matrices

Record the columns whose running sum is one after each row. Each list is one entry longer than the preceding list, and the two strictly increasing lists interlace. In reverse, start with all $n$ columns. Every column in the shorter list that disappears in the longer one contributes a minus sign to the intervening row. Thus a polynomial attached to each list can accumulate all the counts below it. Lean keeps the individual lists of negative cells for small sizes.

## Further reading

[Multiply-refined enumeration of alternating sign matrices](https://arxiv.org/abs/1203.3187) studies joint statistics of the interior and boundary entries. Here the question concerns signs of minors of a coefficient array.

[Lean statements and supporting proofs](../Minuses/Minors.lean) · [Reproduce the experiments](../experiments/minuses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
