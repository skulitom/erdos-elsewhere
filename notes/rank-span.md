# The two extremes

**EE-068 · Stable matching**

> **An n by n Latin square uses 0 through n−1 once per row and column. A matching selects one cell per row and column. It is stable if no entry is smaller than the selection in its row and larger than the selection in its column. For every ε > 0, do arbitrarily large such squares admit a stable matching whose largest and smallest selected numbers differ by at least (1−ε)n?**

## The crossing of two extremes

Suppose one selected number is 0 and another is $n-1$. Look where the row of the latter crosses the column of the former. The entry there can be neither 0 nor $n-1$ by the Latin property. So it lies strictly between them and blocks the matching. The Lean argument makes the two uniqueness steps explicit.

## Half of the board size

Take the main diagonal here.

```text
0 1 2 3 4 5 6 7
1 0 3 2 5 4 7 6
2 3 1 4 6 7 0 5
3 2 4 1 7 6 5 0
4 5 6 7 3 0 1 2
5 4 7 6 0 3 2 1
6 7 0 5 1 2 4 3
7 6 5 0 2 1 3 4
```

The ranks are $0,0,1,1,3,3,4,4$. The script checks all 64 potential blockers. The span is four, while every stable matching on every reduced board of order six has span at most two.

## Beating one half

An eleven-by-eleven example does better. Again take the diagonal, reading A as ten.

```text
0 1 2 3 4 5 7 8 6 9 A
2 0 1 5 3 4 6 7 A 8 9
1 2 0 4 5 3 9 6 7 A 8
3 4 5 2 6 8 A 9 0 1 7
5 3 4 6 2 7 8 A 9 0 1
4 6 3 9 A 2 5 1 8 7 0
7 5 6 8 9 A 4 0 1 3 2
6 7 9 A 8 0 1 5 3 2 4
8 9 A 1 7 6 0 2 5 4 3
A 8 7 0 1 9 2 3 4 6 5
9 A 8 7 0 1 3 4 2 5 6
```

Here the diagonal is $0,0,0,2,2,2,4,5,5,6,6$. The span reaches six.

For any positive $d$, replace an entry $a$ by a $d$ by $d$ cyclic Latin square on $da,\ldots,da+d-1$, with $da$ on its diagonal. Carry each selected cell to the diagonal of its block. Inside a selected block the new matching has a constant value. Outside, the old symbol differed from both selected symbols in its row and column, so the comparisons do not change. The new span is $6d$ on a board of order $11d$.

## Further reading

[How Do I Marry Thee? Let Me Count the Ways!](https://math.hmc.edu/benjamin/wp-content/uploads/sites/5/2019/06/How-Do-I-Marry-Thee.pdf) describes the Latin version of stable marriage, including the constraints on selected ranks.

[Lean statements and supporting proofs](../Partners/Spread.lean) · [Reproduce the experiments](../experiments/partners.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
