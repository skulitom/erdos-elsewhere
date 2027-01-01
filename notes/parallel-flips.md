# Turn them together

**EE-084 · Reconfiguration**

> **Tile a 2n by 2n square with dominoes, n ≥ 1. In one round choose any cell-disjoint 2 by 2 squares each covered by two dominoes and turn each chosen pair a quarter turn. Is the largest minimum number of rounds between two tilings exactly 4n−3?**

## A pair of nested patterns

Each letter gives the orientation at a cell. Consecutive H cells pair from left to right in each horizontal run. V cells pair from top to bottom in each vertical run.

```text
HHHHHH     VHHHHV
VHHHHV     VVHHVV
VVHHVV     VVVVVV
VVHHVV     VVVVVV
VHHHHV     VVHHVV
HHHHHH     VHHHHV
```

At the start, in either picture, only the central square can turn. The shortest simultaneous schedule between the pictures takes nine rounds. Both have 18 dominoes. Their orientations differ at only the four corners of each ring.

## Computing every distance at once

For each tiling list all flippable squares, then every nonempty disjoint subfamily. This gives its neighbors. Store the set of reachable starting tilings at each vertex as a bit vector. Initially each vertex knows only itself. Replace each set by its union with the sets of its neighbors, using the previous round for every update. The first round in which all sets are full gives the diameter.

The Lean relation allows an empty family to pad a shorter schedule. A selected block must be tiled internally before the round and have the opposite orientations after it. An uncovered cell keeps its original partner.

## Further reading

[Distances in domino flip graphs](https://arxiv.org/abs/1608.07072) studies minimum sequences of individual flips. We charge for simultaneous rounds.

[Lean statements and supporting proofs](../Tiles/Rounds.lean) · [Reproduce the experiments](../experiments/tiles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
