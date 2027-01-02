# Where to leave the longest gap

**EE-525 · Interpolation theory**

> **A natural cubic spline is a twice continuously differentiable piecewise cubic interpolant with zero second derivative at both endpoints. Take n ≥ 4 successive gaps with lengths in [1,R], R ≥ 1, and knot values in [−1,1]. Is the largest possible absolute spline value at any gap midpoint attained at the midpoint of a central gap of length R with all other gaps one?**

## The input can stay small even while the curve rises

Use gaps $1,1,2,1,1$ and readings $1,-1,1,1,-1,1$. The curve rises to $67/31$ halfway between the two central ones. A three-gap version shows why the restriction on $n$ matters. At $R=4$ the best midpoint value for gaps $1,4,1$ is $19/7$, smaller than the $37/13$ for $1,1,4$.

## Equations for the whole volume

Index the gaps from zero. Write $h_i$ for a length, $y_i$ for a reading and $p_i$ for one sixth of the spline's second derivative at a knot. Then $p_0=p_n=0$. At an internal knot,

$$h_{i-1}p_{i-1}+2(h_{i-1}+h_i)p_i+h_i p_{i+1}
=\frac{y_{i+1}-y_i}{h_i}-\frac{y_i-y_{i-1}}{h_{i-1}}.$$

The midpoint value is

$$\frac{y_i+y_{i+1}}2-\frac38 h_i^2(p_i+p_{i+1}).$$

The positive diagonal exceeds the sum of the neighboring entries. Thus the system has a unique solution. A midpoint is a linear combination of readings, so the worst magnitude is the sum of the absolute coefficients. In the first example the central coefficient row is $(3,-18,46,46,-18,3)/62$. Its signs tell us which readings to use.

## Further reading

[Cubic splines, Fundamentals of Numerical Computation](https://fncbook.com/matlab/splines/) derives the interpolation and smoothness equations. Here both endpoint second derivatives are fixed at zero.

[Lean statements and supporting proofs](../Splines/Gap.lean) · [Reproduce the experiments](../experiments/splines.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
