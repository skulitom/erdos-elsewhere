# Redraw every collinear sample

**EE-562 · Conditional probability**

> **Draw four distinct points uniformly from an m by n rectangular lattice array, conditional on no three being collinear. For all m ≥ 3 and n ≥ 2, does the probability that the four are vertices of a convex quadrilateral strictly decrease when the width grows from n to n+1?**

## Keep the numerator

Let $C$ count convex samples. In the notation of [EE-561](geoboard-column.md), the new denominator is

$$G=D-(N-3)T+3Q.$$

At three by three the fraction becomes $70/78$. At three by four it becomes $276/324$, which is smaller. The unconditional denominators are 126 and 495 respectively, giving the opposite comparison.

## How the larger counts are made

Group triples by the width $w$ and height $h$ of their smallest axis-aligned containing box. For a single box with positive side lengths, write $g=\gcd(w,h)$. Its total doubled area over triples attaining all four sides is

$$\frac{11w^2h^2+w^2+h^2-g^2}{3}.$$

Every such triple includes at least one corner. Separating triples with three corners, adjacent corners, opposite corners, or only one corner reduces the non-polynomial part to

$$\sum_{x=1}^{w-1}\sum_{y=1}^{h-1}|wy-hx|.$$

Split the inner sum at $\lfloor hx/w\rfloor$. The residues of $hx$ as $x$ runs from zero to $w-1$ are the multiples of $g$ below $w$, each repeated $g$ times. This gives the box formula. Two running sums in each direction account for all translations across a rectangle.

## Further reading

[Sylvester’s Four-Point Problem](https://mathworld.wolfram.com/SylvestersFour-PointProblem.html) describes the continuous analog where collinear triples have probability zero.

[Lean statements and supporting proofs](../Geoboards/Condition.lean) · [Reproduce the experiments](../experiments/geoboards.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
