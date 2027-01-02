# The twelve-step horizon

**EE-470 · Arithmetic dynamics**

> **Cut [0,m]² by x+y ≤ 2m−k. From an exterior point reflect through the vertex for which the directed line from the point to the vertex puts every other vertex strictly on the left. Repeat. Fix integers 1 ≤ k < m and start at (m+1/4+r, 1/2) for integers r ≥ 0. Is the first positive return time T(r) eventually affine on residue classes? That is, do there exist d ≥ 1 and N with T(r+2d)+T(r) = 2T(r+d) for every r ≥ N, all these times being finite?**

## Two speeds

For the smallest table the first two blocks of return times look like this.

```text
r =  0…11     14  18  10  10  42  14  42  66  70  66  28  28
r = 12…23     98 102  38  38 126  42 126 150 154 150  56  56
difference    84  84  28  28  84  28  84  84  84  84  28  28
```

A common asymptotic speed would miss this pattern. Notice also how adding a single unit can shorten a period even at a large radius.

## Why a progression?

Two consecutive reflections compose to translation by twice the difference of the pivots. Far from a fixed polygon, a long stretch of alternating pivots can therefore be recorded by an integer run length. The issue is whether the exceptional steps between such stretches eventually repeat their pattern. See [EE-469](orbit-side.md) for the coordinate convention and the exclusion of singularities.

## Further reading

[Outer Billiards, Arithmetic Graphs, and the Octagon](https://arxiv.org/abs/1006.2782) explores polygonal outer billiards on a different table. The clipped squares here have integral vertices.

[Lean statements and supporting proofs](../Orbits/Ray.lean) · [Reproduce the experiments](../experiments/orbits.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
