# Draw three points, then average

**EE-474 · Linear approximation**

> **On nodes 0,…,n a real matrix must send every data vector to samples of a polynomial of degree at most two and fix every such sample vector. Write L(n) for the smallest possible maximum absolute row sum (sum of absolute entries). For each n ≥ 2, can L(n) be attained by a convex combination of the matrices that interpolate the data at just three distinct nodes and evaluate the resulting quadratic on the whole grid?**

## A cancellation at the endpoint

For four data values the triple omitting node zero extrapolates $3y_1-3y_2+y_3$. The other three triples simply copy $y_0$ there. Giving the exceptional triple weight $1/20$ yields the first row of the optimal matrix in [EE-473](projection-parity.md).

An individual extrapolation may have norm seven. The **average** fit in the example has norm $13/10$. Randomly outputting one interpolant and measuring its error before averaging would be a different problem.

## A finite polytope

Each column of a three-node interpolation matrix is either zero or one Lagrange basis polynomial sampled at every node. Thus membership in their convex hull is a finite linear feasibility test. The question asks whether the hull meets the set of minimizers, allowing other minimizers outside it.

## Further reading

[Determining Projection Constants of Univariate Polynomial Spaces](https://arxiv.org/abs/1801.04205) studies polynomial projection constants on an interval through optimization. Here the domain and output norms are on finite sets.

[Lean statements and supporting proofs](../Projections/Mixtures.lean) · [Reproduce the experiments](../experiments/projections.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
