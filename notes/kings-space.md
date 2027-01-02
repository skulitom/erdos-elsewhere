# How far can a checkerboard unfold?

**EE-596 · Euclidean embedding**

> **Assign points in any finite-dimensional Euclidean space to the squares of an n by n board, n ≥ 2. Points one king move apart must have distance at most one. Is the mean squared distance to the centroid at most (n²−1)/12 + (1 − (n mod 2)/n⁴)/8?**

## Lift the two colors

Send $(i,j)$ to
$$\frac1{\sqrt8}(2i,2j,(-1)^{i+j}).$$

A side changes one coordinate by two and the sign by two before scaling. A diagonal changes two coordinates by two and leaves the sign fixed. All allowed distances are one. The first two coordinates together supply $(n^2-1)/12$. The last gives an extra eighth, less the squared mean on odd boards.

## How to certify an upper bound

Put nonnegative weights on the king edges. Let $N=n^2$ and let $L$ be the weighted graph Laplacian. Write $J$ for the all-ones matrix. If

$$L-I+J/N\succeq0,$$

then summing the quadratic inequality over coordinates bounds the total squared deviation by the weighted sum of squared edge lengths. Thus the variance is at most the sum of weights divided by $N$.

## A candidate certificate for every size

For even $n$, put weight $1/4$ on horizontal edges from even to odd columns and on their vertical counterparts. For odd $n$, a rightward edge from $(i,j)$ has weight

$$\frac{(n+(-1)^j)}{4n^2}
\begin{cases}n-1-i&i\text{ even},\\i+1&i\text{ odd}.\end{cases}$$

Transpose for the vertical edges. Determine the rising diagonal weights by requiring $L(i+j)=i+j-(n-1)$, sweeping each diagonal from its initial corner or boundary. Falling diagonals do not affect this equation, and reflection gives their weights.

The program clears denominators by $8n^2$, checks the total weight and verifies positive semidefiniteness by integer elimination. The nullity is four in all tested cases, as suggested by the constant vector and the three coordinates of the construction.

## Further reading

[The Fastest Mixing Markov Process on a Graph and a Connection to a Maximum Variance Unfolding Problem](https://web.stanford.edu/~boyd/papers/fmmp.html) explains the duality between a geometric variance problem and weighted graph Laplacians.

[Lean statements and supporting proofs](../Kings/Space.lean) · [Reproduce the experiments](../experiments/kings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
