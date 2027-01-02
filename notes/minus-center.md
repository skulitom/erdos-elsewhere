# Where to put two minus signs

**EE-540 · Extremal enumeration**

> **In an n by n matrix with entries 0, 1 and −1, the nonzero entries in each row and column alternate, beginning and ending with 1. For n ≥ 4 put j = floor(n/2) and use indices from 0. Among all choices for the exact set of two negative cells, is a positive maximum number of completions always attained at (j−1,j) and (j,j−1)?**

## One mark invites a product

For a single minus at $(i,k)$ in the interior, choose a positive entry on each of the four rays leaving it. The remaining $n-3$ rows and columns take any permutation. The number is

$$i(n-1-i)k(n-1-k)(n-3)!.$$

This points directly to the center. With two marks, a single plus can work for both. Even just interchanging their columns can change the answer.

## Two marks invite a permanent

Split each row and column into gaps at the minuses, keeping the ends. Make a zero-one matrix indexed by row gaps and column gaps. Enter a one at every pair of gaps sharing a cell. The permanent counts placements of the pluses. If the two marks touch along an edge, the intervening empty gap makes the permanent zero.

The largest counts for sizes four to ten are

$$1,\ 8,\ 80,\ 720,\ 8424,\ 93312,\ 1234944.$$

The proposed pair realizes all seven values. A possible way in is to separate the cases according to how many pluses serve both marks, as in the opposite-corner calculation in [EE-538](minus-few.md).

## Further reading

[Completions of Alternating Sign Matrices](https://doi.org/10.1007/s00373-014-1409-1) studies fixed negative entries. Here the two positions themselves are the optimization variables.

[Lean statements and supporting proofs](../Minuses/Center.lean) · [Reproduce the experiments](../experiments/minuses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
