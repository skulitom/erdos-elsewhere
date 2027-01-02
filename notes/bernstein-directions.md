# Do the two worst coefficients move together?

**EE-574 · Discrepancy theory**

> **Expand (1−2x)ᵏ in the basis binom(n,i)xⁱ(1−x)ⁿ⁻ⁱ and let tₖ(n) = n−2i for the least index i with minimum coefficient. For n = 6 through N score +1 if t₄ and t₆ both increase or both decrease from n to n+1, and −1 otherwise. For every N ≥ 6 is the absolute total at most 3√N?**

## Two grids move at once

Taking the least index selects the **largest** $t$ in a tie. At $n=6,7,8$ the two paths begin $(4,5,4)$ and $(4,5,6)$. One point gained, one lost.

For the [quartic](bernstein-quartic.md) the target square is $3n-4$. For the sextic put $z=t^2$. Up to a positive factor and additive constant, minimize

$$z^3-(15n-40)z^2+(45n^2-210n+184)z.$$

It suffices to check the smallest allowed $z$ and the two grid values bracketing the larger critical point. The latter is asymptotic to $(5+\sqrt{10})n$. Integer square roots avoid changing the direction at an exact tie.

Both paths use the same alternating parity grid. Their leading square-root frequencies have irrational ratio. This suggests cancellation but leaves the size of the worst finite excursion unclear. From $N=473$ to $N=5000$ the cumulative score goes from 60 to $-19$.

## Further reading

[Krawtchouk Polynomial](https://mathworld.wolfram.com/KrawtchoukPolynomial.html) introduces the discrete polynomial family behind the coefficients.

[Lean statements and supporting proofs](../Bernstein/Directions.lean) · [Reproduce the experiments](../experiments/bernstein.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
