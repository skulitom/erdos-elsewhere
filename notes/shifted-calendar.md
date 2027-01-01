# Start on any day

**EE-114 · Periodic coverings**

> **A k-day planting list on a cycle of n sites may repeat locations. In any cyclic shift of the list, the first seed grows to radius k−1, the next to k−2, down to zero. If every shift covers the cycle, must n ≤ (2/3 − ε)k² for some absolute ε > 0 and all sufficiently large k?**

## Put the calendar on the vertical axis

Index a seed by its age $i$ in one chosen shift. In row $r$ of the calendar it has age $(i+r)\bmod k$. Thus the seed covers a triangle of lattice points, wrapping in both dimensions. Copy the rectangle periodically. There are $k$ triangles per area $nk$.

For a planar comparison, round an arbitrary point down to the preceding time row and to the nearest horizontal integer. A seed covering that lattice point at age $a$ reaches the original point if we allow an extra half step of width on either side. Each triangle can be enlarged to an isosceles triangle of height $k+1$ and base $2(k+1)$ by moving the apex back half a unit and extending up to the next time row. The planar translative covering density of a triangle is $3/2$, giving the stated upper bound. The two periods and the single planting per row may impose a further cost.

## A list that repeats halfway

Write $k=2m$. Use $m$ sites spaced $k+2$ apart, once each, then repeat in the same order. At every shift the larger ages at these sites are precisely $m,m+1,\ldots,2m-1$. Neighboring sites have distinct larger ages, summing to at least $k+1$. This leaves no gap. For $m=1$ the single radius-one patch on four sites would miss a site, so take $m\ge 2$.

The experiment searches small calendars directly. Lean proves the adjacent-patch inequality and the conversion of a fixed integer margin into a real fraction.

## Further reading

[How to burn a graph](https://arxiv.org/abs/1507.06524) introduces the graph process behind the growth rule.

[Covering the Plane with Translates of a Triangle](https://doi.org/10.1007/s00454-009-9203-1) studies covering density in the plane. The schedule also imposes two periods and one center per time slot.

[Lean statements and supporting proofs](../Gardens/Calendar.lean) · [Reproduce the experiments](../experiments/gardens.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
