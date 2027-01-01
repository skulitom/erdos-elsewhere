# The price of a bend

**EE-346 · Discrete curvature**

> **A snake is a sequence of distinct closed unit grid squares with two squares sharing an edge exactly when consecutive. Holes are bounded components of its planar complement. If t is the number of direction changes and h the number of holes, is there a constant c > 0 such that t ≥ 2h + c√h for every snake with sufficiently many holes?**

## What a contact uses

A [contact](snake-boundary.md) between squares at $(0,0)$ and $(1,1)$ leaves both $(1,0)$ and $(0,1)$ empty. If the first square is internal to the snake, its neighbors must be west and south. Thus it is a bend and can support only this one contact. An end square has a single neighbor, leaving at most two diagonally opposite-side sites for contacts. Counting both ends of every contact gives $2h\le t+4$.

The question asks whether many bends must go unused. A staircase offers one corner per bend, facing alternately to opposite sides. To use those corners efficiently it needs close neighbors on both sides, and a finite assembly of staircases has a boundary.

## Small paths

ENNWWS goes around a single square in three turns. ENNWNWWSSE makes six turns and closes two holes on its last move. The search minimizes the number of turns for each exact hole count over **all lengths up to** the cutoff. A longer path could save turns.

## Further reading

[Topology and Geometry of Crystallized Polyominoes](https://arxiv.org/abs/1910.10342) studies geometric efficiency when the number of holes is prescribed.

[Lean statements and supporting proofs](../Snakes/Bends.lean) · [Reproduce the experiments](../experiments/snakes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
