# How many dense square-zero signings?

**EE-592 · Asymptotic enumeration**

> **On vertices 0,…,2m−1 put an arrow i → j for every i < j except (1,2),(3,4),…,(2m−3,2m−2). Give the arrows independent choices of sign, fixing all arrows out of zero positive. Let Aₘ count assignments where products along two-arrow paths sum to zero for every ordered pair. Does log₂(Aₘ)/m² tend to 1/2?**

## How the choices grow

Start with vertex zero. Append pairs of vertices and finally a single vertex. A new column must belong to the kernel of the earlier signed adjacency matrix. Two new columns in the same pair can be chosen independently from that kernel since there is no arrow between them.

Require identical columns in each pair. Each new column may take opposite signs at the two rows of every earlier pair, in either order. The contributions cancel. Together with the last singleton this gives at least $2^{m(m-1)/2}$ assignments.

## Room for more

With $2r-1$ vertices already present, the nonzero entries at $(0,1),(2,3),\ldots,(2r-4,2r-3)$ give rank at least $r-1$ by a triangular minor. The kernel has dimension at most $r$. Projection to a suitable set of at most $r$ coordinates is injective on it, giving at most $2^r$ sign vectors. Fixing the first sign halves the possibilities by negation.

Multiplying bounds over the pairs and final singleton gives $A_m\le2^{(m-1)^2}$. The exact counts begin

$$1,\ 2,\ 12,\ 160,\ 4336,\ 224576,\ 21490688.$$

A prefix that allows many distinct new columns may leave very few possibilities later. The experiment intersects the permitted sets row by row and counts extensions of each prefix.

## Further reading

[B-orbits of nilpotent order 2 and link patterns](https://arxiv.org/abs/math/0703371) studies strictly upper triangular matrices with square zero under triangular changes of basis. Here we keep the ordered coordinates fixed.

[Lean statements and supporting proofs](../Cancellations/Entropy.lean) · [Reproduce the experiments](../experiments/cancellations.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
