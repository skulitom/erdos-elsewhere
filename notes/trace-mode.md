# One below the average

**EE-529 · Algebraic statistics**

> **Consider all n by n tables of nonnegative integers with every row and column sum equal to r. The trace is the sum of the main diagonal. If n ≥ 5 and 2 ≤ r ≤ n, is the unique most frequent trace r−1?**

## The mean stays put

Randomly permuting the columns of a fixed table gives mean trace $r$, since each row contributes $r/n$ on average. The same holds for a uniform choice from all tables. The mode can move.

At $r=2$ the first three trace counts, starting at trace zero, are

| Size | 0 | 1 | 2 |
|---:|---:|---:|---:|
| 3 | 3 | 6 | 6 |
| 4 | 42 | 72 | 78 |
| 5 | 870 | 1680 | 1650 |

For size four and margin eleven, the most frequent trace is nine. So the guess cannot simply be extended to every margin.

## Counting rows without losing the diagonal

After filling some rows, record how much each column can still take. Split the columns into two groups according to whether their diagonal entry has already been filled. We can sort the capacities within each group. Relabeling the still-unfilled rows together with their matching columns preserves the trace. Columns with a finished diagonal can be relabeled among themselves.

Fill the next row in all possible ways, shift the trace counts by its diagonal entry and add. The script keeps the multiplicity of every row choice. The Lean definition takes the rows in reverse order and keeps the columns labeled throughout.

## Further reading

[A Markov Basis for Conditional Test of Common Diagonal Effect in Quasi-Independence Model for Square Contingency Tables](https://arxiv.org/abs/0802.2603) studies tables with margins and trace prescribed. Here we compare the sizes of the resulting classes.

[Lean statements and supporting proofs](../Tablesums/Mode.lean) · [Reproduce the experiments](../experiments/tablesums.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
