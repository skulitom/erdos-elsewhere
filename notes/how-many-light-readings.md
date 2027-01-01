# How many readings identify the lamps?

**EE-207 · Inverse potential theory**

> **Two constellations each have n ≥ 1 lamps at unit vectors p, with repetitions allowed. Their readings are the sums of 3/(5−4p·z). If the readings agree at 2n+1 distinct unit vectors z, must the lamp multisets be the same?**

## Two arrangements, one meter

Rotate a regular $n$-gon by $\pi/n$. In the [regular polygon formula](shade-the-glare.md), this reverses the sign of $\cos(n\theta)$. The totals agree at the $2n$ zeros of that cosine. With two lamps one can simply compare the east-west and north-south pairs. At each diagonal point the two dot products are the same up to order.

## An upper bound from degree

There are at most $2n$ distinct directions in the union. Multiply the difference of the two sums by the product of their distinct denominators. Each term now has trigonometric degree at most $2n-1$. A nonzero such polynomial has at most $4n-2$ zeros around the circle, since multiplying by $z^{2n-1}$ with $z=e^{i\theta}$ gives an ordinary polynomial of degree at most $4n-2$.

If the difference vanishes identically, use its rational extension. A lamp of direction $\zeta$ contributes

$$\frac{3z}{5z-2(\bar\zeta z^2+\zeta)}.$$

The two poles are $\zeta/2$ and $2\zeta$. Each inside pole belongs to just one direction, with nonzero residue per copy. The multiplicities must therefore agree.

The experiment counts sampled sign reversals. Tangencies and crossings between samples can be missed, so these counts give examples rather than a proof of the upper bound.

## Further reading

[A potential theoretic minimax problem on the torus](https://arxiv.org/abs/1512.09169) gives background on sums of translates on the circle.

[Lean statements and supporting proofs](../Lanterns/Crossings.lean) · [Reproduce the experiments](../experiments/lanterns.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
