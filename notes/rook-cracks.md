# A broken diagonal of forbidden squares

**EE-311 · Extremal statistical mechanics**

> **On an n by n grid forbid exactly one cell in every row and column. Maximize the number of subsets of remaining cells containing no side neighbors, including the empty subset. Is there an absolute C such that for each n some maximizing pattern has at most C consecutive row pairs whose forbidden columns differ by more than one?**

## When holes help each other

Write a permutation $p$ for the forbidden columns in row order. The diagonal splits the usable board into two disconnected triangles, so its count is a perfect square. At side length four it gives $21^2=441$. Swapping the first two entries and the last two entries gives $496$. That pattern has just one break. Swapping only the middle entries gives $322$.

| Side | Straight diagonal | Adjacent pairs swapped |
|---:|---:|---:|
| 4 | 441 | 496 |
| 6 | 1,311,025 | 1,508,028 |
| 8 | 102,840,793,344 | 117,614,902,036 |

The second column of counts wins in the three exhaustive searches, but its number of breaks grows. At even sizes 10, 12 and 14 the ratio of the swapped count to the straight count falls from about 1.125 to 1.104 to 1.081. The question allows different winners at larger sizes.

Every unbroken segment follows a diagonal. A change from a step of $+1$ to $-1$ would revisit the same column in two rows, which is forbidden. See [EE-312](rook-parity.md) for a different score on precisely the same boards.

## Further reading

[Improved Mixing Condition on the Grid for Counting and Sampling Independent Sets](https://arxiv.org/abs/1105.0914) studies spatial mixing in the hard-core model on the square lattice.

[Lean statements and supporting proofs](../Exclusion/Rooks.lean) · [Reproduce the experiments](../experiments/exclusion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
