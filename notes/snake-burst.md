# A hole at every step

**EE-347 · Geometric growth**

> **A snake is a sequence of distinct closed unit grid squares with two squares sharing an edge exactly when consecutive. Holes are bounded components of its planar complement. Add the squares in order. For every k ≥ 3, is 3k+10 the least length in squares for which the last k additions each increase the hole count?**

## Forced turns

Suppose an eastward move closes a hole by touching an old square to the northeast of the new square. Continuing east or north would create a forbidden edge contact. If the snake continues at all, it must turn south. Similarly for the other orientations. Two turns in the same sense in succession create a forbidden edge in a unit square of centers. Thus the burst traces a staircase.

## A family to try

Write $k=3+2r$ or $k=4+2r$. Concatenate the pieces in the corresponding row, using powers for repetition.

| $k$ | approach | top | descent | foot | finish |
|---|---|---|---|---|---|
| odd | $(EN)^r$ | ENENNWNWWW | $(SW)^r$ | SWSSEENE | $(NE)^r$ |
| even | $(EN)^r$ | ENENNNWNWW | $(SW)^r$ | SWSWSSEENEN | $(EN)^r$ |

Each increase of $r$ introduces six moves and extends the final staircase by two. In the even base case the last four additions contribute $1,1,1,2$ holes. The experiment checks every [contact](snake-boundary.md) and every forbidden edge in these words through $k=60$. The issue for the lower bound is how little material can fit around the staircase.

## Further reading

[Polyominoes with maximally many holes](https://arxiv.org/abs/1807.10231) studies extremal holes without the path restriction.

[Lean statements and supporting proofs](../Snakes/Burst.lean) · [Reproduce the experiments](../experiments/snakes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
