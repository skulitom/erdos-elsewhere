# Four readings for an arbitrary grid

**EE-476 · Approximation on finite sets**

> **On any finite set of at least three distinct real nodes, is there a real matrix that sends every data vector to samples of a polynomial of degree at most two, fixes all such sample vectors, has at most four nonzero columns and has every row sum of absolute entries at most 3/2?**

## Two tight pairs

On $(-1,-r,r,1)$ the quadratic samples form the kernel of the functional $f=(-r,1,-1,r)$ by the three moment equations. Every projection onto this hyperplane is $I-u f^T$ with $f^T u=1$. If its norm is $L$, writing $S=2+2r$ gives

$$1+|u_i|(S-2|f_i|)\le L.$$

Multiply by $|f_i|/(S-2|f_i|)$, sum and use $1\le\sum |u_i f_i|$. This gives $1\le (L-1)(r+1/r)$. Equality is achieved by taking

$$u_i=\frac{\operatorname{sgn}(f_i)}{(r+1/r)(S-2|f_i|)}.$$

The resulting $u_i f_i$ are nonnegative and sum to one, so the diagonal estimates are exact. As $r$ approaches one, the norm tends to $3/2$. Any three-site rule on these four nodes is forced to interpolate. At $r=1/2$ its omitted row has norm at least two.

## Many nodes

For a larger set one has to control the values of all four coefficient polynomials **between** the selected samples too. This is where the spacing of the original grid may help or hurt. Contrast [EE-475](projection-support.md), which asks for exact optimality on a regular grid.

## Further reading

[Determining Projection Constants of Univariate Polynomial Spaces](https://arxiv.org/abs/1801.04205) studies polynomial projection constants on an interval through optimization. Here the domain and output norms are on finite sets.

[Lean statements and supporting proofs](../Projections/Sparse.lean) · [Reproduce the experiments](../experiments/projections.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
