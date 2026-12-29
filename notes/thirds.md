# A third of a sheet

**EE-005 · Convex geometry**

Cut exactly one third off a convex sheet of paper with a single straight cut. Put a dot halfway along the cut. On a fresh copy of the same sheet, try a different cut. Superimpose all possible dots and stretch a rubber band around them.

**Can the band enclose more than one sixth of the sheet? If it encloses exactly one sixth, must the sheet be triangular?**

Let $K$ be a compact convex region in the plane with nonempty interior. For each line splitting its area in the ratio $1:2$, mark the midpoint of the entire chord where the line meets $K$. Write $H$ for the convex hull of these marks and $|K|$ for area. The proposed inequality is

$$
6|H|\le |K|.
$$

Both fractions, the part cut off and the part enclosed, survive any invertible affine change of coordinates. This lets us deform the sheet to simplify a calculation.

## Why one sixth?

Start with a triangle. Every cut isolates a triangle at one corner, possibly with a cut endpoint at a vertex. Write $u,v$ for the fractions of the two adjacent sides measured from the isolated corner to the endpoints. The area fraction of the isolated triangle is $uv$, which can be either $1/3$ or $2/3$.

The midpoint's barycentric coordinates, meaning its three weights on the original vertices, are

$$
\left(1-\frac{u+v}{2},\frac{u}{2},\frac{v}{2}\right).
$$

Each weight lies in $[1/6,1/2]$. Indeed $u,v\in[1/3,1]$, while $u+v\ge2\sqrt{uv}>1$ and $u+v\le1+uv\le5/3$.

The region of weight triples in that box summing to one is a hexagon. Its vertices are all permutations of $(1/2,1/3,1/6)$. They all occur by taking one intercept fraction equal to one and the other equal to $1/3$, and relabeling the vertices. Thus the hexagon is exactly the hull.

Requiring each weight to be at least $1/6$ leaves a triangle with half the original side lengths. Requiring each weight to be at most $1/2$ trims three corner triangles, each at one sixth of the original linear scale. Consequently

$$
\frac{|H|}{|K|}=\left(\frac12\right)^2-3\left(\frac16\right)^2=\frac16.
$$

## A general bound of one quarter

The following argument places every mark in a single smaller copy of the sheet. Write $g$ for the area centroid of $K$ and $m$ for any mark. We will show

$$
2m-g\in K.
$$

It follows that $H\subseteq (g+K)/2$, which gives $|H|\le |K|/4$. For a triangle this is the half-scale triangle before the corners were trimmed. The remaining challenge is to account for the missing area on a general sheet.

### Coordinates adapted to the cut

By separation, it suffices to show $x(g)\le 2x(m)$ for every affine coordinate $x$ nonnegative on $K$. We can assume $x$ varies along the chord, since we can approximate a constant-on-the-chord coordinate by adding a small positive multiple of a nonnegative one that varies.

Scale $x$ so the chord has endpoints at $x=R-1$ and $x=R+1$, with $R\ge1$. Take the cutting line to be $y=0$, with the larger piece above it. Scale $y$ so the areas above and below are $2$ and $1$ respectively. Thus $x(m)=R$.

Write $w(y)$ for the width of a horizontal slice and $r(y)$ for its right endpoint. Both functions are concave on the interval of slice heights, by convexity of $K$. In integrals we extend the width by zero beyond that interval. Choose a supporting line at the right endpoint of the chord, so

$$
r(y)\le R+1+ay.
$$

### Two facts about the widths

Put $W_+(z)=w(2z)$ and $W_-(z)=w(-z)$ for $z\ge0$. Each profile $W$ starts at $2$ and has integral one. Its support ends by $z=1$, since a longer support would force a triangle of area greater than one under its graph by concavity.

For either profile write $\mu=\int_0^1 zW(z)\,dz$. Then

$$
0\le\mu\le\frac13,\qquad \frac12\int_0^1 W(z)^2\,dz\ge\frac43-2\mu.
$$

For the first estimate compare $W$ with $T(z)=2(1-z)$ on $[0,1]$. On the support of $W$, the difference $W-T$ is concave and starts at zero, so it can change sign only from positive to negative. Beyond the support it is nonpositive. Since the two profiles have equal integral, weighting by $z$ gives $\mu\le\int_0^1 zT(z)\,dz=1/3$. The second estimate follows by expanding $\int_0^1(W-T)^2\,dz\ge0$.

### How steep can the supporting line be?

We need the two estimates

$$
-2(R+1)\le a\le\frac{9R-1}{4}.
$$

To see this, take a supporting line $2+py$ above the concave width profile at zero. On either side of zero, the area under its positive part must cover the corresponding piece. If $p<0$ the upper piece gives $2\le-2/p$. If $p>0$ the lower piece gives $1\le2/p$. Thus $-1\le p\le2$.

The upper piece reaches at least height $1/2$, because $\int_0^{1/2}(2+2y)\,dy=5/4<2$. At that height $0\le r(1/2)\le R+1+a/2$, giving the lower estimate for $a$.

For the upper estimate it suffices to consider $a>0$. The lower piece has width $w(-z)\le 2+z$, and its right edge lies at or to the left of $R+1-az$. Its left edge has nonnegative coordinate. Integrating the smaller of these two upper bounds up to $(R+1)/a$, with their intersection at $(R-1)/(a+1)$, gives

$$
1\le\frac{(R+1)^2}{2a}-\frac{(R-1)^2}{2(a+1)}.
$$

Thus $P(a)=2a^2+(2-4R)a-(R+1)^2\le0$. The polynomial has only one positive root. At $q=(9R-1)/4$ we get $P(q)=(R-1)(R+11)/8\ge0$, proving the upper estimate.

### Putting the slices together

Let $u,v$ be the moments $\mu$ for $W_+,W_-$ respectively. A slice has mean coordinate $r(y)-w(y)/2$. Multiply by the slice width, integrate over the sheet and divide by area three. Using the supporting line and the two width inequalities gives

$$
\begin{aligned}
x(g)
&\le R+1+\frac{a(4u-v)}3-\frac{1}{6}\int_{\mathbb R}w(y)^2\,dy\\
&\le R-\frac13+\frac{(4a+4)u+(2-a)v}{3}.
\end{aligned}
$$

The last expression is at most $2R$. Indeed, $0\le u,v\le1/3$ gives these three bounds depending on the signs of their coefficients.

| Slope | Upper bound on $x(g)$ |
| --- | --- |
| $a\le-1$ | $R-(1+a)/9\le 2R$ |
| $-1\le a\le2$ | $R+(1+a)/3\le 2R$ |
| $a\ge2$ | $R+(4a+1)/9\le 2R$ |

The outer cases use the slope estimates above. This proves the claimed containment for every mark.

## Related work and status

Chevallier, Fruchard and Vîlcu study the lines that cut off a fixed fraction of the area in [Envelopes of α-sections](https://arxiv.org/abs/1509.02084). Berele and Catoiu examine equal-area and equal-perimeter cuts of polygons in [Bisecting envelopes of convex polygons](https://doi.org/10.1016/j.aam.2022.102342). Here we measure the convex hull of the chord midpoints for a one-third cut.

This AI-assisted candidate and its partial arguments have not undergone independent mathematical review. Novelty and open status remain unverified. [The Lean file](../Cuts/Sheet.lean) formalizes the two targets and checks containment in the original sheet, the triangle's coordinate bounds, the area arithmetic and two scalar steps in the centroid argument. The slice estimates and the full geometric arguments are given in prose.

[Back to Erdős Elsewhere](../README.md)
