# One more cube breaks away

**EE-455 · Robust connectivity**

> **Inside an intact outer shell is an n by n by n array of cubes. Remove cells with no two sharing a face. Every remaining cell must reach the shell by face steps through remaining material. Require this last property to survive deletion of any one further remaining cell, with the outer shell intact. Does the maximum initial number removed divided by n³ tend to 11/32?**

## A pattern worth repeating

The four slices below make a period. A hash is a cavity. Read the slices from left to right.

```text
#...    .#.#    ..#.    .#.#
..#.    #...    .#.#    #...
#...    .#.#    ..#.    .#.#
.#.#    ..#.    #...    ..#.
```

The four slices together contain 22 cavities. The script checks connectivity to the permanent shell with each possible further cell missing. Even a successful periodic construction leaves an upper bound to find.

## A local restriction

Every interior solid cell needs at least two solid neighbors. One can count right angles at such a cell. If it has degree $d$, there are at most $\binom d2-\max(0,d-3)$ perpendicular pairs of solid neighbors, since some pairs have to point in opposite directions. On the other hand each elementary square with just one cavity forces a solid right angle at the opposite corner. A sharper count may have to keep track of how these corners fit together.

## Further reading

[High-dimensional holeyominoes](https://arxiv.org/abs/2104.04558) studies asymptotically many holes in connected unions of cubes. These questions fix a container or use periodic boundaries.

[Lean statements and supporting proofs](../Cavities/Damage.lean) · [Reproduce the experiments](../experiments/cavities.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
