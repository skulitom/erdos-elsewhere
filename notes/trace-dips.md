# Every other deficit

**EE-530 · Log-concavity**

> **Consider all n by n tables of nonnegative integers with every row and column sum equal to r. The trace is the sum of the main diagonal. For n ≥ 3 and r ≥ 1 write aₖ for the number with trace nr−k. Among 1 ≤ k < nr, do the indices where aₖ² < aₖ₋₁aₖ₊₁ always form an initial segment of the positive odd numbers?**

## The price of a diagonal deficit

Start at the only table of trace $nr$, with $r$ along the diagonal. Remove the off-diagonal entries of any other table and read them as directed edges with multiplicities. Every vertex has equal indegree and outdegree because its row and column sums agree. The deficit $k$ is the number of edges.

A single edge cannot balance. Two can go out and back, and three can make an oriented triangle. Thus the list begins

$$1,\quad 0,\quad \binom n2,\quad 2\binom n3.$$

Already at $k=3$ we see competition between a triangle and two pairs of opposite edges. At $n=4,r=2$ the first five counts are $1,0,6,8,27$. Since $8^2<6\cdot27$, the triangle count gives a genuine second dip.

## How far does the pattern travel?

At $n=3,r=5$ the counts at deficits zero through ten are

$$1,0,3,2,6,6,12,12,21,22,33.$$

A dip need not be smaller than both neighbors. It means being below their geometric mean. The question asks whether an even index can ever dip, or whether an odd dip can reappear after one is skipped. [EE-531](trace-cutoff.md) keeps the deficit fixed and changes the size of the table instead.

## Further reading

[A Markov Basis for Conditional Test of Common Diagonal Effect in Quasi-Independence Model for Square Contingency Tables](https://arxiv.org/abs/0802.2603) treats the main diagonal as an additional constraint. Here its value varies one unit at a time.

[Lean statements and supporting proofs](../Tablesums/Dips.lean) · [Reproduce the experiments](../experiments/tablesums.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
