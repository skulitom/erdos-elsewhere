# A square garden without edges

**EE-115 · Metric coverings**

> **Plant k seeds on an n by n square grid with opposite sides identified. Their final radii are 0 through k−1, one of each, in horizontal and vertical steps. For every k ≥ 1 can we cover some such grid with n² ≥ (2k³+k)/3 − Ck² for an absolute constant C?**

## Where the missing area goes

The shell at positive distance $i$ in the plane has $4i$ points. Summing shells, then summing patches, gives

$$ V(k)=\sum_{i=0}^{k-1}(2i^2+2i+1)=\frac{2k^3+k}{3}. $$

Reduction modulo $n$ may identify two points within the same patch. Distinct patches may overlap too. Both losses count against the same budget. The tolerance in the question is comparable with the area supplied by a constant number of extra large seeds, since $V(k+1)-V(k)=2k^2+2k+1$.

## Six seeds

On an $11$ by $11$ torus place the seeds in order of **increasing** final radius at

$$ (7,2),\ (6,1),\ (6,9),\ (8,5),\ (4,5),\ (0,0). $$

All 121 sites are covered out of an area budget of 146. For side 12 there are only two units to spare. The experiment excludes this case by fixing the largest patch at the origin, restricting the next center to one octant by symmetry, then trying all remaining choices that pass the area test.

In coordinates $u=x+y$, $v=x-y$ the planar diamonds are axis-parallel squares on the sublattice where $u$ and $v$ have the same parity. This suggests organizing similar sizes in rows, while keeping track of both the parity and the two transformed periods.

## Further reading

[Improved Bounds for Burning Fence Graphs](https://arxiv.org/abs/1911.01342) studies the same spreading rule on rectangular grids.

[Lean statements and supporting proofs](../Gardens/Diamonds.lean) · [Reproduce the experiments](../experiments/gardens.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
