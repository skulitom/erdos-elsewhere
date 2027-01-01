# The penalty for integer nodes

**EE-355 · Numerical analysis**

> **For d+1 distinct nodes in {0,…,n}, their cost is the sum over nodes x of the reciprocal of the product of distances from x to all other nodes. Whenever n ≥ d² and d ≥ 1, is the minimum cost at most (2^(2d−1)/n^d)·(1+d³/(6n²))?**

## The benchmark

On $[0,n]$, the shifted Chebyshev polynomial $T_d(2x/n-1)$ is bounded by one and has leading coefficient $2^{2d-1}/n^d$. At its $d+1$ extrema the signs alternate. The [leading-coefficient formula](node-drift.md) proves that these nodes minimize the cost over the continuum.

At $d=3$ and $n=12$ those locations are integers $0,3,9,12$. They give cost $1/54$. When $n=17$ and $d=4$ the locations are no longer integral. The minimum $1/630$ exceeds $128/17^4$ by a relative factor of about $3.57\%$.

## The proposed scale

Near an interior extremum a displacement changes the polynomial value only at second order. The extrema cluster near the endpoints, so summing those changes requires more care than estimating just the middle one. At $(17,4)$ the scaled excess is exactly $832609/5160960$. At $(68,5)$, the [sixteen-way tie](node-ties.md), it is $208658/1299375$.

## Further reading

[The Growth of Polynomials Bounded at Equally Spaced Points](https://epubs.siam.org/doi/abs/10.1137/0523054) studies bounds on polynomials controlled at grid points.

[Lean statements and supporting proofs](../Nodes/Loss.lean) · [Reproduce the experiments](../experiments/nodes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
