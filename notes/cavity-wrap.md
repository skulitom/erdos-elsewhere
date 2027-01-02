# Stitching layers together

**EE-456 · Periodic topology**

> **On a cubic grid of side 3m, m ≥ 2, with opposite faces identified, remove cells no two of which share a face. Require the other cells to remain face-connected after any zero, one or two further losses. Is the maximum initial number removed 9m³−2m+1?**

## The degree bound

Each surviving cell must have at least three surviving neighbors, or two failures could isolate it. Each cavity uses six incidences with solid cells. There are at most three such incidences per solid cell. This gives the upper bound $9m^3$.

## A candidate repair

Hollow out every position with $x+y+z\equiv0\pmod3$. The solid cells split into $m$ layers, each comprising two successive residues of the sum modulo $3m$. The cavity planes lie between consecutive layers.

Fill back two cells in each interface except one, where just one is filled. Each restored site has three neighbors on each side. Thinking of the layers as a cycle, two further losses cannot wipe out two different interfaces. The program tests the full cell graph, including losses inside a layer. The question asks whether a different global arrangement can do better.

## Further reading

[High-dimensional holeyominoes](https://arxiv.org/abs/2104.04558) studies asymptotically many holes in connected unions of cubes. These questions fix a container or use periodic boundaries.

[Lean statements and supporting proofs](../Cavities/Torus.lean) · [Reproduce the experiments](../experiments/cavities.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
