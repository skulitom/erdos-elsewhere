# One more subinterval

**EE-178 · Positive quadrature**

> **Suppose a nonnegative weighted average over the n+1 equally spaced sites from −1 to 1 integrates every polynomial of degree at most d for the uniform probability measure. Must some nonnegative weights on the n+2 equally spaced sites do the same, for every n ≥ 1?**

## A finer grid can lose the old sites

On the grid $x_i=2i/n-1$, $0\le i\le n$, we may choose any nonnegative weights $w_i$. Exactness for the uniform probability distribution on $[-1,1]$ means

$$\sum_i w_i x_i^k=\begin{cases}1/(k+1)&k\text{ even},\\0&k\text{ odd}\end{cases}$$

for every $k$ from 0 through the target degree. In particular the weights sum to one. An unused site has weight zero.

If $n$ divides the new number of intervals we can simply reuse the same coordinates. Consecutive interval counts share only the endpoints. There is room for trouble even before imposing nonnegativity. With exactly $d+1$ sites the weights are forced by interpolation.

## Nine versus ten sites

At $d=n=8$, integrate the polynomial equal to one at the center and zero elsewhere on the grid,

$$L(x)=\prod_{j=1}^4\left(1-\frac{16x^2}{j^2}\right).$$

Its uniform average is $-4540/28350$, so the center weight would be negative. For $n=9$, give the five pairs at absolute coordinates $1/9,3/9,5/9,7/9,1$ total weights proportional to $5778,19344,1080,15741,2857$, dividing by 44800 and splitting each pair evenly. They are all positive and give the required moments.

The finite search averages a rule with its reflection and works in squared coordinates. At degree $2d$ it needs at most $d+1$ squared sites. If a support is larger, a linear dependence among the moment columns lets us vary the weights, preserving the moments, until a weight vanishes.

## Further reading

[Characterization of Positive Quadrature Formulas](https://epubs.siam.org/doi/abs/10.1137/0512079) studies positivity and exactness in quadrature formulas. Here the available sites are prescribed.

[Lean statements and supporting proofs](../Quadrature/Grid.lean) · [Reproduce the experiments](../experiments/quadrature.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
