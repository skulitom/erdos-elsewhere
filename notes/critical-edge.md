# Which roots push a critical point farthest out?

**EE-369 · Complex geometry**

> **Take the monic polynomial P whose roots are n distinct vertices of the regular 2n-gon of complex 2n-th roots of unity. For n ≥ 3, is the largest possible modulus of a zero of P′ attained by taking n consecutive vertices?**

## The first arc

Rotate three consecutive sixth roots so that the middle one is 1. The other two, $a$ and $b$, satisfy $a+b=ab=1$. Consequently

$$ P(z)=(z-1)(z^2-z+1),\quad P'(z)=3z^2-4z+2. $$

Its critical points $(2\pm i\sqrt2)/3$ have squared modulus $2/3$. Choosing alternate vertices instead gives $z^3-1$ up to rotation, with both critical points at zero.

## Why the polygon matters

The convex hull bound alone allows points arbitrarily close to the unit circle. Here all roots are simple and the grid fixes their minimum separation. It is conceivable that one tight group together with a few distant roots could do better than the arc.

The experiment reduces the search by rotations and reflections, solves the derivative numerically, and reconstructs its coefficients as a check. The reported extrema are numerical evidence. Lean represents the derivative by the product rule, using squared magnitudes throughout.

## Further reading

[A Stability Version of the Gauss-Lucas Theorem and Applications](https://arxiv.org/abs/1805.10454) gives context on bounds for critical points in terms of the roots.

[Lean statements and supporting proofs](../Critical/Edge.lean) · [Reproduce the experiments](../experiments/critical.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
