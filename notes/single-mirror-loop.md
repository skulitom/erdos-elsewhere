# A room with just one circuit

**EE-249 · Lattice models**

> **In each cell of an n by n grid pair the sides as NW and SE, or NE and SW. Join across shared sides. Length counts arcs, including both visits if a ray uses both arcs of a cell. For n ≥ 2, can a board have exactly one closed circuit of length L if and only if L is a positive multiple of four no larger than 4⌈(n−1)²/2⌉?**

## The boundary tax

Every closed path alternates horizontal and vertical moves and balances the two senses of each. Its length is divisible by four. There are $2n^2$ arcs altogether. The $4n$ entrances give $2n$ open routes, of which at most four can use a single arc, one at each corner. This leaves at most $2n^2-4n+4$ arcs for a circuit. Round down to a multiple of four.

## Build from little squares

Use alternating tiles starting with NW and SE in the upper left. At every other interior grid vertex the four surrounding arcs form a circuit. Number these vertices by the zero-based row and column $(i,j)$ of the tile above and to their left. Keep a prefix of them in increasing order of $\max(i,j)$, breaking ties by row and then column.

The script switches the tile toward the upper left to join each kept circuit after the first to an earlier neighbor, moving diagonally inward at the two axes. It opens up unused circuits in reverse order by switching the lower-right tile. Why do those later switches never cut a piece off the chosen circuit?

## Further reading

[Truchet Tilings and Renormalization](https://arxiv.org/abs/1103.6046) studies the curves produced by joining copies of two arc tiles.

[Lean statements and supporting proofs](../Mirrors/Single.lean) · [Reproduce the experiments](../experiments/mirrors.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
