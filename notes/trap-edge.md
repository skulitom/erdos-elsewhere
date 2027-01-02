# How far apart are the first two particles?

**EE-587 · Boundary asymptotics**

> **At n strictly increasing positions on a line, suppose each coordinate xᵢ equals the sum over j ≠ i of (xᵢ−xⱼ)/|xᵢ−xⱼ|³. Write gᵢ = xᵢ₊₁−xᵢ with indices starting at zero. As n tends to infinity, does n times the sixth power of the first gap converge to a finite strictly positive limit?**

## The end feels the whole chain

Let $R=-x_0$ and $g=g_0$. Multiplying the force equation of the first particle by $g^2$ gives

$$R g^2=1+\sum_{j=2}^{n-1}\left(\frac{g}{x_j-x_0}\right)^2.$$

The first neighbor contributes exactly one. Everything farther away can matter too. If $R^3$ has order $n\log n$ as suggested by a continuum approximation, then the proposed edge scale would make the right side grow like $(\log n)^{1/3}$. Extending the central spacing law uniformly all the way to the first gap is risky.

## A slow drift

The first two rescaled values are 8 and $75/16$. At 100, 200, 400, 800 and 1600 particles the values are approximately $1.17868,1.07983,1.00796,0.95355,0.91093$. The data are compatible with a positive limit but could also hide logarithmic decay.

Use `python experiments/trap.py --large --edge` with NumPy for the long chains. Floating-point Newton steps only propose positions. Integer residual bounds as in [the gap question](trap-hankel.md) put the last scaled value between 0.910925 and 0.910927.

## Further reading

[Minimum energy state of the one-dimensional Coulomb chain](https://journals.aps.org/pre/abstract/10.1103/PhysRevE.55.4017) develops a density approximation for an inhomogeneous trapped chain.

[Lean statements and supporting proofs](../Trap/Edge.lean) · [Reproduce the experiments](../experiments/trap.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
