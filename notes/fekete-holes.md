# Four holes instead of four sites

**EE-556 · Discrete orthogonal weights**

> **Delete exactly four sites from the integers 0 through n, n ≥ 5. Maximize the product of all pairwise distances among the remaining sites. Are 17, 38 and 67 the only endpoints n with at least three maximizing deletion sets?**

## Why the binomial coefficients appear

Write $D(S)$ for the product of distances, $G=\{0,\ldots,n\}$ and $H$ for the holes. The product of distances from a hole $h$ to the rest of the grid is $h!(n-h)!$. Multiplying over the holes counts every distance between holes twice. Thus

$$D(G\setminus H)=\frac{D(G)}{(n!)^4}\,D(H)\prod_{h\in H}\binom nh.$$

This competition between central weight and mutual separation makes the answer quite different from [EE-555](fekete-four.md).

## The fourth prediction fails

At 17 the winners are $(5,7,9,12)$, $(5,7,10,12)$ and $(5,8,10,12)$. The endpoints 38 and 67 give similar triples. But 104 gives only $(43,49,54,60)$ and its reflection.

For exact enumeration, compare optimal hole vectors on grids ending at $n-1$ and $n$. Under midpoint rounding as in [EE-553](fekete-ties.md), both the left factorial arguments $h$ and the right arguments $n-h$ become as balanced as possible across the two grids. Balancing decreases their factorial product strictly if the original arguments differed by two or more. Thus each hole stays or advances one, leaving just sixteen choices for the next grid.

## Further reading

[Geometric Weakly Admissible Meshes, Discrete Least Squares Approximations and Approximate Fekete Points](https://arxiv.org/abs/0902.0215) provides the interpolation setting. Complementing a design on a uniform grid produces a different weighted problem.

[Lean statements and supporting proofs](../Fekete/Holes.lean) · [Reproduce the experiments](../experiments/fekete.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
