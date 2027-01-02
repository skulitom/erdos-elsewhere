# Counting the patterns that kill the cube

**EE-590 · Enumerative linear algebra**

> **On n ordered vertices 0,…,n−1 start with all arrows pointing from smaller to larger. For m ≥ 2 delete exactly m−1 arrows. Is the number of deletion sets making all three-arrow path counts between prescribed endpoints even equal to (5m²−11m+8)/2 when n = 2m, and m when n = 2m+1?**

## One extra vertex changes the shape

For $n=2m+1$ put a singleton at each end. Between them place $m-1$ paired blocks and one more singleton. Delete the arrows within pairs as in [the construction](cancellations-density.md). The internal singleton has $m$ possible locations among the blocks, already giving the proposed total.

For even sizes $4,6,\ldots,16$ the counts are

$$3,\ 10,\ 22,\ 39,\ 61,\ 88,\ 120.$$

The second differences are all five. At eight vertices, deleting $(2,3),(4,5),(2,7)$ works even though two deletions share a tail. A count based solely on paired blocks would miss it.

## A local test

For fixed endpoints $i<j$, count intermediate pairs $i<u<v<j$ with all three required arrows intact. The parity must vanish for each interval separately. Extending the diagram one vertex at a time only creates new tests for intervals ending at the new vertex.

## Further reading

[B-orbits of nilpotent order 2 and link patterns](https://arxiv.org/abs/math/0703371) studies strictly upper triangular matrices with square zero under triangular changes of basis. Here we keep the ordered coordinates fixed.

[Lean statements and supporting proofs](../Cancellations/Cubes.lean) · [Reproduce the experiments](../experiments/cancellations.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
