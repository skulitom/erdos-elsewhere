# A fair die for nonnegative cumulants

**EE-308 · Quadrature and free probability**

> **Choose one of n numbers in [0,1] uniformly, allowing repeats, then multiply by an independent fair sign to form X. Set M(z) = Σ_{j≥0} E[X^(2j)] z^j and define r_j by M(z) = 1 + Σ_{j≥1} r_j z^j M(z)^(2j). If r₁ ≥ 1/4 and r₂,…,r_k ≥ 0 for k ≥ 2, must n ≥ c k³ for an absolute c > 0?**

## A six-face example

Write the squared radii on the faces. Zero is allowed and repeated faces count separately. With

$$0,\quad0,\quad3/10,\quad3/10,\quad3/10,\quad9/10$$

the first four nonconstant moments of the squared radius are $0.3,0.18,0.135,0.1134$. These equal $q,2q^2,5q^3,14q^4$ at $q=0.3$. Consequently the next three even free cumulants after the variance vanish. The search on the grid of tenths reaches $k=4$ but no further with six or fewer faces.

## Why ask for a cube?

For a semicircle law on $[-1,1]$, the variance is $1/4$ and all the later free cumulants vanish. Within distance $k^{-2}$ of one endpoint its density is of order at most $k^{-1}$ and the interval has mass of order $k^{-3}$. This suggests the equal-weight scale for matching moments. Here even the target moments can change. Can nonnegative extra cumulants concentrate more mass near the edge and reduce the number of faces?

See [EE-307](cumulant-barrier.md) for the contrasting problem with arbitrary weights.

## Further reading

[Speicher, Lecture Notes on Free Probability Theory](https://arxiv.org/abs/1908.08125) develops free cumulants and their relation to moments.

[Chebyshev-type Quadratures for Doubling Weights](https://arxiv.org/abs/1507.01505) studies the number of equal-weight nodes needed for exact moment matching.

[Lean statements and supporting proofs](../Cumulants/Equal.lean) · [Reproduce the experiments](../experiments/cumulants.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
