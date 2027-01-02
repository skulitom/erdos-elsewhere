# One more column of pegs

**EE-561 · Geometric probability**

> **Choose four distinct points uniformly without replacement from an m by n rectangular array of equally spaced lattice points. Success means that all four are vertices of their convex hull. For every m ≥ 4 and n ≥ 2, does the probability of success strictly increase if a column is added, giving m by n+1 points?**

## Three ways a sample can look

Write $N=mn$, $D=\binom N4$. A sample can be strictly convex, have a point inside a triangle, or contain a collinear triple. Let $T,Q$ count collinear triples and collinear quadruples in the whole grid. There are $(N-3)T-3Q$ samples of the third kind, correcting the fourfold count of four points on one line.

Let $A$ be the sum of twice the areas of all triangles. The strict convex count is

$$C=D+\tfrac12\left(\binom N3-A-(N-2)T\right)+Q.$$

To see this, sum Pick's formula for interior points over triples. Each pair contributes its coordinate-difference gcd to the boundary count $N-2$ times. The sum of these gcds is $\binom N2+T$. Degenerate triples must be removed. A pair with gcd $g$ accounts for $g-1$ triples having it as their outer pair, each contributing $1-g$ to the formal interior count. Thus add back $\sum(g-1)^2=T+2Q$.

## A separate check

Lean uses signed triangle areas. Delete each of the four points in turn and alternate signs. With no zero in the resulting list, these are coefficients of an affine dependence. Two of each sign indicate crossing diagonals. A lone coefficient of either sign identifies an interior point.

The experiment compares this direct test with the counting formula on all rectangles through six by six. For the four-row comparison the first probabilities are $18/35,92/165,519/910$.

## Further reading

[Sylvester’s Four-Point Problem](https://mathworld.wolfram.com/SylvestersFour-PointProblem.html) describes the continuous geometric probability problem.

[OEIS A189413](https://oeis.org/A189413) tabulates convex quadrilaterals on square grids.

[Pick’s theorem](https://mathworld.wolfram.com/PicksTheorem.html) relates lattice area and point counts.

[Lean statements and supporting proofs](../Geoboards/Widen.lean) · [Reproduce the experiments](../experiments/geoboards.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
