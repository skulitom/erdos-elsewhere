# A gap around the regular polygon

**EE-370 · Polynomial inequalities**

> **Take the monic polynomial P whose roots are n distinct vertices of the regular 2n-gon of complex 2n-th roots of unity. Exclude the two choices that are themselves regular n-gons. For n ≥ 3 must P′ have a zero z with |z|^n ≥ 1/2?**

## An equality family

For $n=2m$, take the roots of

$$ P(z)=(z^m-1)(z^m-i). $$

All $2m$ points lie on the $4m$-th root grid and their $2m$-th powers include both signs. Differentiation gives $mz^{m-1}(2z^m-1-i)$. The nonzero critical points therefore satisfy

$$ |z|^{2m}=|(1+i)/2|^2=1/2. $$

The remaining $m-1$ critical points are at zero. Lean handles $m=2$ by writing the roots in opposite pairs.

## Two ways to score a critical set

The proposed bound is on just the largest radius. The example above saves on the other radii by concentrating many critical points at the center. Minimizing the [sum of squares](critical-moment.md) leads to a different candidate.

## Further reading

[A Stability Version of the Gauss-Lucas Theorem and Applications](https://arxiv.org/abs/1805.10454) gives context on bounds for critical points in terms of the roots.

[Lean statements and supporting proofs](../Critical/Gap.lean) · [Reproduce the experiments](../experiments/critical.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
