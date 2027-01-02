# An entire plateau is stuck

**EE-420 · Combinatorial optimization**

> **In a convex n-gon the cost of each diagonal is the shorter boundary distance in sides. Costs add. Call a triangulation trapped if a cheaper one exists but no sequence of flips of nonincreasing total cost reaches a cheaper one. Does a trap exist for every n ≥ 11?**

## How far can a tie take you?

Label the vertices 0 through 10. Use these eight diagonals.

```text
1–10   2–4   2–10   4–7   4–10   5–7   7–10   8–10
```

Flipping $1$–$10$ to $0$–$2$ costs nothing. Flipping $2$–$4$ to $3$–$10$ costs two extra. The equal moves lead to 176 states including the original, all of cost 22. None admits a cheaper flip. The global minimum is 21.

## Search in reverse

Start at all global minima and allow only equal or uphill steps. Everything reached has a route down. Among the unreached states, any state of smallest cost is trapped. For 11, 12, 13 and 14 vertices the numbers of unreached states are 176, 2160, 2080 and 1176.

The Lean formulation describes a nonempty family closed under equal moves, with no downhill exit and a strictly cheaper witness elsewhere.

## Further reading

[Triangulations and mesh generation](https://www.csun.edu/~ctoth/Handbook/chap29.pdf) surveys triangulations and local changes.

[Flip Graphs of Degree-Bounded (Pseudo-)Triangulations](https://arxiv.org/abs/0903.2184) studies flip connectivity with constraints on vertex degrees.

[Lean statements and supporting proofs](../Flips/Trap.lean) · [Reproduce the experiments](../experiments/flips.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
