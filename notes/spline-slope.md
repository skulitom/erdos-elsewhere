# Put the shortest steps together

**EE-527 · Spline inequalities**

> **A natural cubic spline is a twice continuously differentiable piecewise cubic interpolant with zero second derivative at both endpoints. Given a multiset of n ≥ 2 positive real gaps, permute them and prescribe knot values in [−1,1]. Is the largest possible absolute derivative at any knot attained at the left endpoint with the gaps in nondecreasing order?**

## Beyond a large secant

At the left edge of a gap the derivative equals

$$\frac{y_{i+1}-y_i}{h_i}-h_i(2p_i+p_{i+1}),$$

where $p$ is defined in [EE-525](spline-gap.md). At the right edge use the same secant plus $h_i(p_i+2p_{i+1})$. The equations at the internal knots make the two calculations agree.

At gaps $1,2,3$ the derivative at the very first knot has the weights

$$(-396,432,-40,4)/336.$$

Alternating the signs of the readings gives $109/42$. Interchanging the final two gaps leaves the first secant alone, but changes the weights to $(-486,512,-35,9)/426$. Their absolute sum is smaller.

## A possible route

Eliminate the second derivatives starting at the far end. Each elimination changes the next diagonal entry and the coefficient of the remaining secants. An exchange proof would need to compare two adjacent gaps with the same remaining tail. Even if that settles the endpoint comparison, an interior knot can draw information from both directions. Can it ever beat the sorted endpoint?

## Further reading

[Cubic splines, Fundamentals of Numerical Computation](https://fncbook.com/matlab/splines/) discusses continuity of derivatives at interpolation knots. Here the quantity being maximized is the common slope.

[Lean statements and supporting proofs](../Splines/Slope.lean) · [Reproduce the experiments](../experiments/splines.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
