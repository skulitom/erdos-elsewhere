# Three surviving segments

**EE-289 · Zonotope area**

> **Let v₁,…,vₙ be planar vectors whose squared lengths sum to n, with n ≥ 4. Can one always keep three positions so that the sum of the three absolute pairwise determinants is at most 2 sin(π/n) + sin(2π/n)?**

## The shape that survives

A vector $u$ gives a segment from $0$ to $u$. Form the set of all sums of one point from each of three segments. Its area is $|\det(u,v)|+|\det(v,w)|+|\det(w,u)|$. Indeed adding a segment to a convex figure increases its area by the segment length times the width perpendicular to that segment.

Choose $n$ unit vectors at angles $j\pi/n$ for $0\le j<n$. Three successive angles give exactly the displayed bound. Any triple cuts the half-circle into three gaps of size at least $\pi/n$ summing to $\pi$. The sum of their sines is concave on this triangle of possible gaps, so its minimum occurs at a vertex, where two gaps are as small as possible.

## A near miss on the integer grid

For $(1,-2),(1,2),(2,-1),(2,1)$ the squared lengths sum to 20. Each triple has area 12. A common rescaling by $1/\sqrt5$ gives area $12/5$, close to $1+\sqrt2$. The question allows unequal lengths, where the same gap argument no longer settles the optimum.

## Further reading

[Tight Frames and Related Geometric Problems](https://arxiv.org/abs/1804.10055) relates volume questions for projections and sections of polytopes to tight frames.

[Frames, Graphs and Erasures](https://arxiv.org/abs/math/0406134) considers reconstruction after coefficients are erased. Here the objective is geometric.

[Lean statements and supporting proofs](../Frames/Survival.lean) · [Reproduce the experiments](../experiments/frames.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
