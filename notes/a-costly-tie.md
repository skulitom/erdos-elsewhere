# A costly tie

**EE-213 · Pivot growth**

> **For a nonsingular square matrix of signs ±1, eliminate a largest absolute entry at each step by complete pivoting, breaking ties freely. Can the ratio of the highest to the lowest achievable peak entry magnitude be arbitrarily large as the size grows?**

## Rules of elimination

From the current matrix take a nonzero entry $p=a_{ij}$ of greatest absolute value. Delete its row and column and replace each surviving entry by

$$a_{uv}-a_{uj}a_{iv}/p.$$

Ties are free choices. The absolute values of the successive pivots form the trace. Their maximum is the largest absolute entry ever seen, because complete pivoting always takes the current maximum. Call it the peak. We only compare full runs, equivalently runs on nonsingular input.

Rows and columns are numbered from zero **in the current matrix**, keeping the surviving order. Lean stores an integer matrix divided by a common signed denominator. The step multiplies the current denominator by the integer pivot and uses cross multiplication in the numerator. Recorded magnitudes are reduced fractions.

## Two ways out of one tie

Here `+` and `-` mean $1$ and $-1$.

```text
++-++
+---+
--+++
--+-+
+++-+
```

Both paths start at $(4,4)$. Next take $(3,1)$ or $(2,3)$. Full paths appear in the Lean file. The two traces are

$$1,2,2,2,2 \qquad\text{and}\qquad 1,2,2,4,1.$$

The absolute products both equal 16, as required by the determinant. In the first update every surviving entry is $0$ or $\pm2$, forcing the second magnitude on nonsingular inputs of size at least two. After that an update can at most double the peak in one step, by the triangle inequality. The question concerns extra growth due entirely to tie breaking.

## Further reading

[Entry growth in Gaussian elimination](https://arxiv.org/abs/2608.19189) treats worst-case entry growth in general matrices. The question here restricts the input and the pivot rule.

[Lean statements and supporting proofs](../Pivots/Choices.lean) · [Reproduce the experiments](../experiments/pivots.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
