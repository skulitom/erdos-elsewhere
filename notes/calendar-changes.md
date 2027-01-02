# How much rewiring?

**EE-484 · Transportation polytopes**

> **An n by n nonnegative integer table has every row and column sum equal to d ≥ 1. A calendar of d permutations must send i to j exactly Aᵢⱼ times for every table entry Aᵢⱼ. Charge one each time an index i changes its image from one day to the next, with no charge for the first day and no wraparound. For every n ≥ 2 is some calendar's total charge at most 2(n−1)²?**

## Why this number?

The affine dimension of the doubly stochastic polytope is $(n-1)^2$, since the upper left $(n-1)$ by $(n-1)$ block determines the rest. A finite union of lower-dimensional simplices cannot cover its relative interior. Choose a rational point outside all hulls of at most $(n-1)^2$ vertices, then clear denominators. Any calendar for the resulting table needs at least $(n-1)^2+1$ different days in the sense of different permutation patterns. Each actual change costs at least two.

## A small tight walk

For the displayed table, try

```text
012   102   120   120   210   201   201
```

There are four changes, each a transposition. A calendar requiring the full dimension bound on its number of patterns has no room for a more costly change. The question is whether a suitable decomposition and a cheap ordering can always be found together.

## Further reading

[Birkhoff's Decomposition Revisited](https://arxiv.org/abs/2011.02752) studies sparse decompositions for scheduling. The ordering of the individual matchings is part of the problem here.

[Lean statements and supporting proofs](../Calendars/Changes.lean) · [Reproduce the experiments](../experiments/calendars.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
