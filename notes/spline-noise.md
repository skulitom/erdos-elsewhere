# The gap moves to the edge

**EE-526 · Propagation of uncertainty**

> **A natural cubic spline is a twice continuously differentiable piecewise cubic interpolant with zero second derivative at both endpoints. Give its knots independent centered readings of variance one. Among n ≥ 5 unit gaps, stretch one to a length R ≥ 1. Consider the variance halfway along the stretched gap. Is there a threshold 2 < t < 5 depending on n such that a central placement maximizes it for R ≤ t and an end placement for R ≥ t, with their variances equal only at t?**

## The sign pattern disappears

Use the equations of [EE-525](spline-gap.md). If the stretched gap's midpoint has coefficient row $w$, the variance is $\sum_j w_j^2$. The Lean formulation computes each coefficient by interpolating a single unit reading against zeros. This avoids a choice of probability distribution.

For five gaps we get the following values.

| Length | Center | End |
|---:|---:|---:|
| 2 | $79/62$ | $28695/22898$ |
| 3 | $60611/29584$ | $12553585/5999648$ |

The crossing is near $2.44103$ here, near $4.75088$ at nine gaps and near $4.80556$ at fifty.

## Checking a continuum of lengths

Let $D$ be the determinant of the tridiagonal coefficient matrix. Multiplying every entry of $w$ by $8RD$ clears the denominators. Only two rows of the matrix depend on $R$, so its determinant and its minors have degree at most two. The extra factors $R$ and $R^2$ in the cleared midpoint formula give degree at most five for each cleared weight. Thus a variance numerator has degree at most ten and a denominator at most six.

A cross-multiplied difference of two variances therefore has degree at most sixteen. The script recovers it exactly from seventeen integer evaluations. In powers of $R-1$, center minus end has one sign change. Its signs at two and five are opposite, so Descartes' rule gives exactly one crossing. For all other interior positions, center minus that position has nonnegative coefficients.

## Further reading

[Cubic splines, Fundamentals of Numerical Computation](https://fncbook.com/matlab/splines/) explains the linear system behind the coefficient rows. The variance test uses natural endpoint conditions.

[Lean statements and supporting proofs](../Splines/Noise.lean) · [Reproduce the experiments](../experiments/splines.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
