# One sample per row and column

**EE-180 · Cubature on a square**

> **Is there an absolute C such that for every d ≥ 1 one can choose n ≤ C d⁴ distinct real levels in [−1,1] and permute them so that averaging over the n pairs (level, permuted level) integrates every polynomial of total degree at most d for the uniform probability measure on the square [−1,1]²?**

## A four-point rule

Set $t=1/\sqrt{15}$. Multiply both rows of this array by $t$ and read the points column by column.

| | 1 | 2 | 3 | 4 |
| --- | ---: | ---: | ---: | ---: |
| Horizontal | −3 | −1 | 1 | 3 |
| Vertical | −1 | 3 | −3 | 1 |

Opposite pairs cancel every odd total degree. Both mean squares are $5t^2=1/3$. The four unscaled products are $3,-3,-3,3$, so the mixed quadratic has mean zero. These checks exhaust the nonconstant monomials through degree three.

## Growing the rule

A one-dimensional exact equal-weight rule of degree $d$ with order $d^2$ sites gives order $d^4$ pairs by a full Cartesian product. The product does not obey the distinct-coordinate constraint. The question asks whether the same scale is possible with just one occupied point per row and column.

The experiment tries all permutations of equally spaced levels for small sizes. The search through degree three uses integer checks on the mixed moments before rescaling. The question allows an arbitrary choice of levels.

## Further reading

[Numerical cubature using error-correcting codes](https://arxiv.org/abs/math/0402047) studies reductions of equal-weight product formulas.

[Chebyshev-type Quadratures for Doubling Weights](https://arxiv.org/abs/1507.01505) discusses the number of equal-weight samples needed for polynomial exactness. The uniform interval has quadratic order in the degree.

[Lean statements and supporting proofs](../Quadrature/Square.lean) · [Reproduce the experiments](../experiments/quadrature.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
