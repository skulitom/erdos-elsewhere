# How high is the pass?

**EE-419 · Reconfiguration**

> **For n = 3·2ᵏ, k ≥ 1, on a labeled convex n-gon let T be the least total diagonal cost, each diagonal charged its shorter boundary span in sides. Is 2^(k−1) the smallest integer d such that every pair of minimum triangulations can be connected by single flips never costing more than T+d in total at any state?**

## Four steps around the hexagon

Take the inner triangle on vertices 0, 2, 4 and rotate it to the odd vertices. Exchange one diagonal at a time.

| Remove | Insert | Total after |
| --- | --- | --- |
| 0–4 | 2–5 | 7 |
| 0–2 | 1–5 | 7 |
| 2–4 | 3–5 | 7 |
| 2–5 | 1–3 | 6 |

## At a larger scale

Doubling the boundary with ears lets one replay a path on even vertices at twice the excess. This only connects minima that stay on the same parity of vertices. A one-step rotation of the optimum has to cross parity, which is the part the doubling trick misses.

To measure the height, retain only triangulations costing at most $T+d$ and search from a single minimum. A path that is very long but stays under the ceiling is just as useful as a short one.

## A larger certificate

At 24 vertices the eight optima have cost 72. With ceiling 75 the component of the displayed recursive optimum has 16,965 members and misses its one-step rotation. Raising the ceiling to 76 lets 37 flips connect the two. The script contains that path, checks every exchange and verifies the smaller component directly. Rotations of the same path suffice to link all eight optima.

## Further reading

[Triangulations and mesh generation](https://www.csun.edu/~ctoth/Handbook/chap29.pdf) surveys triangulations and local changes.

[Flip Graphs of Degree-Bounded (Pseudo-)Triangulations](https://arxiv.org/abs/0903.2184) studies flip connectivity with constraints on vertex degrees.

[Lean statements and supporting proofs](../Flips/Barrier.lean) · [Reproduce the experiments](../experiments/flips.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
