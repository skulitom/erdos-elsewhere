# Two points on the walk

**EE-088 · Discrete geometry**

> **A finite list of planar vectors of Euclidean length at most one sums to zero. Can they be reordered so that any two vertices of the resulting closed walk are at distance at most two?**

## The cost of going around a line

Take $k$ copies of $+1$ and $k+1$ copies of $-k/(k+1)$. Multiply the steps by $k+1$. Either step then advances by $k+1$ modulo $2k+1$. Since $2(k+1)-(2k+1)=1$, the first $2k+1$ vertices, including the start, occupy distinct residue classes. Their range is at least $2k$. Restoring scale gives diameter at least

$$ \frac{2k}{k+1}. $$

This range is attained by always representing the current residue in $0,\ldots,2k$. Consecutive representatives differ by one of the two allowed steps. Returning to zero forces the right multiplicities.

## From radius to diameter

Bergström’s planar theorem supplies a reordering in which every vertex is within $\sqrt5/2$ of the origin. This gives diameter at most $\sqrt5$. A direct comparison of pairs could do better. Equivalently, we want a circular order for which the vector sum of **every consecutive block** has length at most two. Complementary blocks have opposite sums.

The experiment enumerates orders for a finite set of directions. It fixes one occurrence as first because rotating a closed walk translates its vertex set. Lean uses squared distances and counts repeated arrows with list permutations.

## Further reading

[On the Power of Linear Dependencies](https://www.renyi.hu/~barany/cikkek/steinitz.pdf) gives the classical planar radius bound on page 4. The diameter question compares every pair of vertices.

[Lean statements and supporting proofs](../Arrows/Diameter.lean) · [Reproduce the experiments](../experiments/arrows.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
