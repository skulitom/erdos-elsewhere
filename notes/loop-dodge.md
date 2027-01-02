# One grid with an extra escape

**EE-503 · Extremal set theory**

> **On the m equally spaced sites of a loop, call a set safe if no three of its marks cut the loop into the sides of an acute triangle. For every m ≥ 5 is its maximum size floor(m/2)+1, with exactly one exception at m = 12 where the maximum is eight?**

## The easy half

Take the consecutive sites $0,\ldots,\lfloor m/2\rfloor$. For any three, the piece crossing the unused half is at least half the circumference. Even an ordinary nondegenerate triangle is impossible.

On twelve sites mark residues 0 and 1 modulo three. The eight marks lie all around the loop. Among their triples a number of triangles do exist, but all are right or obtuse. Adding site 2 creates a cut at $0,2,7$ with gaps $2,5,5$.

## An obstruction from short progressions

Write $m=2j+1$. The cyclic order obtained by repeatedly adding $j$ visits all sites, since twice that step is $-1$ modulo $m$. Three consecutive terms have gaps $1,j,j$, hence score in [EE-501](loop-five.md). Every length-three window in that order contains at most two marks. Counting the windows gives $3|S|\le2m$. This leaves a gap to the semicircle construction.

For the finite search rotate one mark to zero. After each choice delete all later sites that could complete a forbidden triple with the new mark and any earlier one. Stop if even taking all remaining sites could only tie the record. Each branch either reaches a larger safe set or certifies that its entire family can be skipped.

## Further reading

[Things to do with a broken stick](https://arxiv.org/abs/1009.0890) treats the acute case for random pieces. Here the aim is to avoid that event completely.

[Lean statements and supporting proofs](../Loops/Avoid.lean) · [Reproduce the experiments](../experiments/loops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
