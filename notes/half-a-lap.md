# Half a lap apart

**EE-002 · Convex geometry**

Two walkers follow the boundary of a convex park in the same direction at the same speed. They start half a lap apart. Tie a straight string between them and mark its midpoint. What shape of park makes the mark roam the most?

On a circular track the mark stays still. The same thing happens on every centrally symmetric track, including every ellipse and rectangle. On a triangle it draws another triangle.

## The question

Let $\gamma$ be a unit-speed traversal of the boundary of a compact convex region in the plane with nonempty interior and perimeter one. Extend it with period one. Put

$$
m(t)=\frac{\gamma(t)+\gamma(t+1/2)}{2},\qquad
A=\operatorname{area}\bigl(\operatorname{conv}\{m(t):0\le t\le 1/2\}\bigr).
$$

Imagine stretching a rubber band around all the marks. We measure the area inside that band, even if the path itself crosses or retraces a segment.

> **Does every such park satisfy $A\le\sqrt{3}/576$? If so, does equality force an equilateral triangle?**

For an equilateral triangle of side $1/3$, each walker meets a vertex in turn. The three marks at these events lie one quarter of the way from the centroid toward the three vertices. The intervening motions are straight. The inner triangle has side $1/12$ and area $\sqrt{3}/576$.

## How to try a polygon

Stop whenever either walker hits a vertex. Between stops, their velocity vectors are constant, so the midpoint travels in a straight line. This gives an exact finite reduction for any convex polygon. Pair each vertex with the point half a lap ahead, take the midpoints, then compute their convex hull. The implementation in [checks.py](../checks.py) uses floating point for those steps.

## Why the triangle case works

Write $a,b,c$ for the sides opposite angles $\alpha,\beta,\chi$. Let $s=1/2$ be the semiperimeter and $x=s-a$, $y=s-b$, $z=s-c$. During a half-lap the two walkers together traverse the full boundary. They spend exactly $x$ units of time on the pair of sides $b,c$, since the time with one of them on side $a$ is $a$. A side is shorter than half a lap, so they never share one.

The two forward velocities on $b,c$ form the angle $\pi-\alpha$. Their average has length $\sin(\alpha/2)$. The midpoint triangle therefore has perimeter $P=\sum_{\rm cyc} x\sin(\alpha/2)$. By Cauchy–Schwarz and the half-angle formula,

$$
P^2 \le s\sum_{\rm cyc} x\sin^2(\alpha/2)
=sxyz\left(\frac{1}{bc}+\frac{1}{ca}+\frac{1}{ab}\right)
=\frac{sxyz}{abc}\le\frac{1}{16}.
$$

The last inequality uses $abc=(y+z)(z+x)(x+y)\ge 8xyz$, with equality only when $x=y=z$. Among triangles with perimeter $P$, the equilateral one has largest area $P^2/(12\sqrt3)$ by Heron's formula. This proves the proposed bound and equality case for all triangular parks.

## A bound for general tracks

The same length bound $P\le 1/4$ holds for the midpoint path over half a lap. Here is an argument for polygons.

On each interval between vertex events let $u_i,v_i$ be the two unit velocities, $t_i$ the duration and $w_i=(u_i+v_i)/2$. We have

$$
\sum_i t_i=1/2,\qquad \sum_i t_iw_i=0,\qquad P=\sum_i t_i|w_i|.
$$

The line segments joining $u_i$ to $v_i$ in the unit disk meet pairwise. Indeed, pairs of points half a lap apart interlace in boundary order. The tangent directions turn in the same cyclic order by convexity, allowing coincident directions.

Keep the vectors fixed and maximize the last sum over all nonnegative durations satisfying the first two constraints. A maximizer exists with at most three positive durations. To see this, if there are more, the corresponding vectors $(1,w_i)$ in three dimensions are linearly dependent. Perturb the durations along this dependence in both directions. At a maximum the objective stays constant, so continue until one positive duration vanishes.

If the maximum is positive, the nonzero $w_i$ must balance. Two pointing in opposite directions would give disjoint chords, since the chord with nonzero midpoint $w_i=r_i n_i$ lies on the line $n_i\cdot p=r_i$, where $r_i=|w_i|$ and $|n_i|=1$. Thus exactly three nonzero vectors remain, with nonparallel directions surrounding the origin.

Their three lines bound a triangle containing the origin. Its vertices lie in the unit disk by the chord intersections. Its side lengths $\ell_i$ are proportional to $t_i r_i$, since both lists balance the three outward unit normals and this dependence is unique up to scale. Hence

$$
\frac{P_{\max}}{1/2}
=\frac{\sum_i\ell_i}{\sum_i\ell_i/r_i}
\le\frac{\sum_i\ell_i r_i}{\sum_i\ell_i}.
$$

The inequality compares the weighted harmonic and arithmetic means. The right side equals twice the triangle's area divided by its perimeter, hence its inradius. Every triangle in the unit disk has inradius at most $1/2$. Indeed, for vertices $p,q,r$, the sum of the squared side lengths is $3(|p|^2+|q|^2+|r|^2)-|p+q+r|^2\le9$. Thus its perimeter is at most $3\sqrt3$, and the triangle area bound above gives the claimed inradius bound.

It follows that $P\le1/4$. The convex hull of a closed polygonal path has perimeter at most the length of that path, by projecting onto lines and integrating the widths. The isoperimetric inequality now gives

$$
A\le \frac{1}{64\pi}\approx0.004974.
$$

Inscribed polygons with mesh tending to zero have perimeters tending to one. After normalizing, their constant-speed parametrizations converge uniformly to the track. The midpoint paths then converge uniformly too, and the areas of their convex hulls converge by continuity of convex area. This extends the bound to all the tracks in the question.

The gap between this and the triangle's $0.003007\ldots$ is the point of the problem. A longer midpoint path helps, but so does a rounder hull. Can one get enough of both?

## Related work and status

Dumitrescu and coauthors study the same midpoint curve in [On Geometric Dilation and Halving Chords](https://tizian.cs.uni-bonn.de/publications/degkr-gdhc-05.pdf). He, Martini and Wu examine length inequalities in [Halving closed curves in normed planes and related inequalities](https://files.ele-math.com/articles/mia-12-55.pdf). The objective here is the area of the convex hull.

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to One Lap](../README.md)
