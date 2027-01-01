# How much of a random room sees the outside?

**EE-252 · Random lattice paths**

> **In each cell of an n by n grid pair the sides as NW and SE, or NE and SW. Join across shared sides. Length counts arcs, including both visits if a ray uses both arcs of a cell. Choose each pairing independently with probability one half. If M(n) is the expected total length of the open routes, counting each once, is M(n)^4 bounded above and below by positive constant multiples of n^7 for all sufficiently large n?**

## Count from both ends

For a fixed board sum the lengths of rays started at all $4n$ entrances. Every open path occurs twice and every closed path occurs zero times. The resulting half-sum counts arcs, so a cell visited from the boundary on two different arcs contributes two.

On a two-by-two board, fifteen states expose all eight arcs and one exposes only four. The mean is therefore $124/16$. The extremes for larger boards span linear and quadratic scales, as [EE-249](single-mirror-loop.md) and [EE-250](shortest-escape.md) illustrate.

## A quarter of a power

The target would put the expected visible fraction $M(n)/(2n^2)$ on the scale $n^{-1/4}$. A numerical diagnostic multiplies this fraction by $n^{1/4}$. Slow drift in a small range of sizes can mimic a different exponent. The script gives a standard error with each sampled mean and keeps those rows separate from enumeration.

## Further reading

[Zero density of open paths in the Lorentz mirror model for arbitrary mirror probability](https://arxiv.org/abs/1406.4796) examines the density of open trajectories in a random mirror setting.

[Truchet Tilings and Renormalization](https://arxiv.org/abs/1103.6046) studies the curves produced by joining copies of two arc tiles.

[Lean statements and supporting proofs](../Mirrors/OpenPaths.lean) · [Reproduce the experiments](../experiments/mirrors.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
