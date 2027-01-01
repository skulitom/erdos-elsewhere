# Equal chances

**EE-070 · Probabilistic combinatorics**

> **An n by n Latin square uses 0 through n−1 once per row and column. A matching selects one cell per row and column. It is stable if no entry is smaller than the selection in its row and larger than the selection in its column. Suppose n ≥ 2 and under a uniformly random stable matching every cell is equally likely to be selected. Must some cut between consecutive numbers separate the matchings, so that each stable matching uses numbers entirely on one side of the cut?**

## Equal chances with extra solutions

Consider the following square.

```text
0 1 2 3
1 0 3 2
2 3 1 0
3 2 0 1
```

The entries 0 and 1 occupy two separate two-by-two squares. Each square allows either constant choice, giving four stable assignments that only use 0 and 1. Another four only use 2 and 3. Each cell occurs twice.

## An obstruction to mixing

For each number $s$, let $F_s$ match each row to the column containing $s$. In a stable assignment write $x_i,y_j$ for the selected numbers in row $i$ and column $j$.

Look at a cut immediately above $t$. Both $F_t$ and $F_{t+1}$ map the rows with $x_i>t$ onto the columns with $y_j>t$. For $F_t$ an image below $t$ would block, and an image equal to $t$ would force the row itself to have selected $t$. The row and column sets have equal size. For $F_{t+1}$ use the complementary sets, reversing the roles of row and column, or note that a row above $t+1$ cannot point below it and a row at $t+1$ selects its own entry.

Consequently the high rows are a union of cycles of $F_t^{-1}F_{t+1}$. If this permutation is a single cycle, the cut separates all solutions. Conversely if there are two or more cycles, choose $t+1$ on just one cycle and $t$ elsewhere. The result is a matching and the numbers are consecutive, hence stable. In the displayed square the switch between 1 and 2 is one cycle.

Uniformity is a condition on individual cells. Why should it force even one such global switch?

## Further reading

[The Stable Marriage Problem and Sudoku](https://www.tandfonline.com/doi/full/10.1080/07468342.2023.2261183) compares several kinds of preference profiles. We keep opposite preferences on a single Latin square and sample among stable assignments.

[Lean statements and supporting proofs](../Partners/Uniform.lean) · [Reproduce the experiments](../experiments/partners.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
