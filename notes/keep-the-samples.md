# Keep every old sample

**EE-177 · Nested quadrature**

> **For every j ≥ 1 can we simultaneously choose 4^j distinct nonzero points in [−1,1], in opposite pairs, whose equal-weight average integrates every polynomial of degree at most 2^j against the uniform probability measure, with each level containing the previous one?**

## Two levels on paper

Write a pair as $-\sqrt{s},+\sqrt{s}$ with $0<s\le1$. Odd powers cancel. To be exact through degree $2d$, the list of distinct squares must have average $1/(2k+1)$ for its $k$th powers for $k=0,\ldots,d$. This is the integral of $x^{2k}$ divided by the length of the interval.

Use these numerators, with a common denominator of 90.

| Points | Old numerators | Added numerators |
| ---: | --- | --- |
| 4 | none | 15, 45 |
| 16 | 15, 45 | 1, 2, 4, 37, 62, 74 |

The eight numerators in the second level have sum 240 and sum of squares 12,960. Dividing by $8\cdot90$ and $8\cdot90^2$ yields $1/3$ and $1/5$.

## Why nesting matters

For a power already covered by both levels, subtract the old sum from the new one. The added points alone have exactly the right average. For a higher power, their average must correct whatever error the old points made. The Lean statement works with the squares, so the sample count is twice the list length.

## Further reading

[Chebyshev-type Quadratures for Doubling Weights](https://arxiv.org/abs/1507.01505) discusses the number of equal-weight samples needed for polynomial exactness. The uniform interval has quadratic order in the degree.

[Lean statements and supporting proofs](../Quadrature/Nested.lean) · [Reproduce the experiments](../experiments/quadrature.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
