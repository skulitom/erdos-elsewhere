# Counting bright spots

**EE-208 · Modes of circular densities**

> **For n ≥ 1 unit vectors p in the plane, does the sum of 3/(5−4p·z), as z runs around the unit circle, have at most n strict local maxima?**

## The peak can move

Put lamps at $(4/5,3/5)$ and $(4/5,-3/5)$. The middle direction is stationary by reflection. For two directions $(c,\pm s)$ the second angular derivative at the middle is

$$\frac{24(8s^2-c(5-4c))}{(5-4c)^3}.$$

This is positive for the pair above. But replace them by $(12/13,\pm5/13)$, and the sign becomes negative. Two separated lamps can therefore produce a peak in the empty gap. Lean checks the changes of sign in the numerator.

## A bound without geometry

Write $d_j=5-4\cos(\theta-\alpha_j)$. Multiplying the derivative of the total by $\prod d_j^2$ leaves a trigonometric polynomial of degree at most $2n-1$. Unless the total is constant, it has at most $4n-2$ stationary points. Between successive strict maxima there must be minima, so there are at most $2n-1$ strict maxima. A constant has none.

The regular polygon has exactly $n$ strict peaks by [the explicit sum](shade-the-glare.md). Could a sufficiently irregular placement make an extra one? Sampling alone cannot settle this. For a nearly flat curve a small oscillation can be easy to miss.

## Further reading

[A potential theoretic minimax problem on the torus](https://arxiv.org/abs/1512.09169) discusses extrema of sums on the circle.

[Lean statements and supporting proofs](../Lanterns/Peaks.lean) · [Reproduce the experiments](../experiments/lanterns.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
