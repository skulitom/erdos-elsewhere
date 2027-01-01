# One fixed bank

**EE-123 · Log-concavity**

> **Fix any noncrossing pairing above 2n ordered dots. Let aⱼ be the number of noncrossing pairings below them making exactly j loops together. Is aⱼ² ≥ aⱼ₋₁ aⱼ₊₁ for every 1 < j < n?**

## A polynomial at each drawing

Put $F_a(x)=\sum_{j=1}^n a_j x^{j-1}$. The leading coefficient is one. Obtaining $n$ loops uses two dots per component, forcing a copy of the original matching below.

For three nested pairs $F_a(x)=2+2x+x^2$. Its roots are nonreal. Dividing the coefficients by $1,2,1$ gives $2,1,1$, which fails log-concavity. Both familiar strengthenings fail in the same small example.

For eight nested pairs the coefficient list is

$$ 174,\ 428,\ 430,\ 254,\ 104,\ 32,\ 7,\ 1. $$

The near tie at the peak need not appear for a different upper drawing. The target concerns each drawing separately.

## A possible counting map

In the product $a_{j-1}a_{j+1}$, one lower drawing has two more loops than the other. Reconnecting two arches can merge or split loops. A counting argument would have to perform opposite operations while keeping both lower drawings planar, and recover the original two drawings from the result. The fixed upper matching is available to guide the choices.

Lean states the coefficient inequality directly and checks the small polynomial's obstruction to stronger tests.

## Further reading

[Asymptotics for a Class of Meandric Systems, via the Hasse Diagram of NC(n)](https://arxiv.org/abs/1708.05188) connects the loop statistic to a distance in the lattice of noncrossing partitions.

[Lean statements and supporting proofs](../Meanders/Spectrum.lean) · [Reproduce the experiments](../experiments/meanders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
