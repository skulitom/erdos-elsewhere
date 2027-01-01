# The shortest possible worst escape

**EE-250 · Discrete geometric optics**

> **In each cell of an n by n grid pair the sides as NW and SE, or NE and SW. Join across shared sides. Length counts arcs, including both visits if a ray uses both arcs of a cell. Among boards with no closed circuit, is the minimum possible longest boundary-to-boundary route equal to 2n−2 for even n and 2n−1 for odd n?**

## A central obstruction

A ray changes coordinate direction at every visit. A route using an arc of a central cell on an odd board must put in enough moves of each kind to reach the nearest edge in both directions. On an even board there are four central cells. At any one of them one must account for both arcs, including the possibility that the same ray uses both.

## Two flipped mirrors

With the NW and SE pairing everywhere, the longest rays follow zigzags with $2n-1$ visits. On an even board try changing just the two central cells on the main diagonal to the opposite pairing. At $n=4$ the eight route lengths, sorted, become

$$1,\ 1,\ 3,\ 3,\ 6,\ 6,\ 6,\ 6.$$

Their sum is 32, accounting for every arc. The Lean predicate checks all possible starting ports, including interior ones. A partial trip within an open route cannot exceed the full trip.

## Further reading

[Truchet Tilings and Renormalization](https://arxiv.org/abs/1103.6046) studies the curves produced by joining copies of two arc tiles.

[Lean statements and supporting proofs](../Mirrors/Escape.lean) · [Reproduce the experiments](../experiments/mirrors.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
