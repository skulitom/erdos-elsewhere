# Half credit for a straight line

**EE-564 · Geometric probability**

> **Choose four distinct points uniformly from an m by n lattice array. Score one if all four are vertices of their convex hull, half if any three are collinear, and zero otherwise. Write H(m,n) for the mean score. Is n⁴[H(n−1,n+1)−H(n,n)] strictly between zero and one for every n ≥ 3, and does it tend to one?**

## Cancel the large term

Keep the notation of [EE-561](geoboard-column.md). The total credit, doubled, is

$$2C+(N-3)T-3Q=2D+\binom N3-A-T-Q.$$

This removes the factor of $N$ multiplying the collinear-triple count. A sample of four points on one line also receives just half a point, regardless of how many collinear triples it contains.

## A tiny difference with a consistent sign

At side three the square scores $47/63$, while the two by four rectangle scores $53/70$. Their difference times $3^4$ is $9/10$.

At sides 7, 120 and 701 the scaled gains are roughly $0.842,0.953,0.997$. The raw convexity probability changes direction repeatedly in this range. Does the simplified identity force one sign at every size, even where divisibility makes the underlying counts fluctuate?

## Further reading

[Sylvester’s Four-Point Problem](https://mathworld.wolfram.com/SylvestersFour-PointProblem.html) describes the convexity probability before assigning credit for degeneracies.

[Lean statements and supporting proofs](../Geoboards/Credit.lean) · [Reproduce the experiments](../experiments/geoboards.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
