# The cost of one odd direction

**EE-290 · Finite frame theory**

> **Call a list of planar unit vectors (xᵢ,yᵢ) tight if the sums of xᵢ² and yᵢ² are equal and the sum of xᵢyᵢ is zero. Let A be the sum of absolute determinants over all unordered pairs of positions. For each m ≥ 1, is the minimum A over tight lists of length 2m+1 equal to (m/2)√(4m²−1) + √(m(2m+1))?**

## Doubling the angles

Replace a unit vector $(x,y)$ by $(x^2-y^2,2xy)$ on the circle. Tightness says the new points have centroid zero. Each original absolute determinant is half the chord length between its two new points. In particular a fixed vector contributes $(2m+1)/2$ in squared determinants against the full list.

## Two large groups and a singleton

Take one doubled point at $(1,0)$. Place $m$ copies at each of the two points with first coordinate $-1/(2m)$. The two large groups contribute $(m/2)\sqrt{4m^2-1}$ to the area, and the singleton adds $\sqrt{m(2m+1)}$.

The experiments test all triples of positive multiplicities $a,b,c$ summing to $2m+1$ for which the centroid can vanish. The three weighted radii then form a triangle. By the cosine rule the contribution between groups $a$ and $b$ is $\tfrac12\sqrt{ab((a+b)^2-c^2)}$. An arbitrary tight list can use many more than three directions.

## Further reading

[Tight Frames and Related Geometric Problems](https://arxiv.org/abs/1804.10055) relates volume questions for projections and sections of polytopes to tight frames.

[Lean statements and supporting proofs](../Frames/Odd.lean) · [Reproduce the experiments](../experiments/frames.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
