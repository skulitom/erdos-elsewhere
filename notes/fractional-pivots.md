# Must a fraction appear?

**EE-215 · Integer matrices**

> **A nonsingular n by n sign matrix has determinant of absolute value 2^(n−1). Does some sequence of largest-magnitude pivots in Gaussian elimination give only integer pivot magnitudes?**

## A small determinant

See [EE-213](a-costly-tie.md) for the complete pivoting convention. Subtract the first row from every other row. Each of those $n-1$ rows is even, so every nonzero determinant has magnitude at least $2^{n-1}$. Equality is possible. Border an $(n-1)$-square matrix of ones with diagonal $-1$ by a row and a column of ones. Its first update at the border corner is $-2I$.

The determinant magnitude is the product of absolute pivots. Lean tests this using the products of the reduced numerators and denominators in one full trace. If a wholly integral trace exists, its entries must all be powers of two.

## Two traces with the same product

```text
--+-+-
---+-+
-++++-
-+--+-
+++-++
-++-++
```

Taking the bottom right entry first allows both $1,2,2,4,3,2/3$ and $1,2,2,2,2,2$. The first path illustrates why looking only at the product does not settle the question. We only require integrality of the pivots, so intermediate entries elsewhere may be fractional.

## Further reading

[Some new results on the maximum growth factor in Gaussian elimination](https://arxiv.org/abs/2303.04892) studies elimination with restricted sets of input entries.

[Lean statements and supporting proofs](../Pivots/Dyadic.lean) · [Reproduce the experiments](../experiments/pivots.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
