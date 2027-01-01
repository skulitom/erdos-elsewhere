# One step short of a power of two

**EE-239 · Discrete inequalities**

> **On the integers 0 through N, take real values f with both endpoints zero. Require 2f(i) ≤ 2 + f(i−d) + f(i+d) whenever d is a power of two and both neighbors exist. For every r ≥ 1 and 2^(r−1) < N ≤ 2^r, is f(i) ≤ 2r/3 + 4 at every point?**

## The end of the grid matters

On eight intervals the maximum height is $9/4$. On seven, the profile

$$\tfrac15(0,12,14,18,18,14,12,0)$$

is feasible and already reaches $18/5$. Cutting one interval removes the radius-four test altogether. The question allows a fixed extra four units, independent of how many scales are present.

## Two directions of iteration

The parabola $P(i)=i(N-i)$ bounds every admissible function from above. A positive maximum of $f-P$ would force the same maximum at both neighbors by the radius-one inequality, eventually reaching an endpoint. Replace each interior bound simultaneously by the minimum over allowed radii of one plus the average of its two neighbors. This preserves the upper bound.

Starting the same iteration at zero yields feasible lower examples. Indeed the update is monotone, so each iterate lies below its successor, precisely the required inequalities. Integer numerators and powers of two suffice for both runs.

## Further reading

[Extremal Approximately Convex Functions and Estimating the Size of Convex Hulls](https://arxiv.org/abs/math/9807107) studies extremal functions under approximate midpoint inequalities.

[Lean statements and supporting proofs](../Tents/Width.lean) · [Reproduce the experiments](../experiments/tents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
