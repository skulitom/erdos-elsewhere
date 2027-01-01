# Choose the next window

**EE-086 · Decision trees**

> **A hidden domino tiling of a 2n by 2n board, n ≥ 1, is one of T possibilities. A query gives the horizontal or vertical orientation at one chosen cell. May one always identify the tiling in at most ⌈log₂ T⌉ + n − 1 queries in the worst case, if each query can depend on all previous answers?**

## A question with two possible answers

A depth-$d$ binary tree can return at most $2^d$ different tilings, which gives the lower bound. We allow repeated queries. Removing such a query can only save time.

On the four-by-four board, six queries suffice to distinguish the 36 tilings. A fixed list of six cells fails, as the [fixed-window problem](fixed-windows.md) explains. For six-by-six there are 6,728 tilings and a tree of depth at most 15, compared with 17 fixed observations.

## Searching without storing a tree

Label every candidate tiling by one bit position. Each cell defines a bit mask selecting the candidates with a vertical domino there. For a remaining set $S$ and budget $d$, try cells that split $S$ into two parts of size at most $2^{d-1}$. Recurse on **both** parts. A positive result is a construction because each recursive call supplies the next choice. Empty and singleton sets require no more queries.

The same procedure for four-by-six gives an obstruction to the strongest rectangular version. There are 281 tilings. Searching all admissible first queries and their continuations rules out depth nine, and a depth-ten tree succeeds.

The Lean target quantifies over a complete list of tilings and any bit budget $b$ large enough for its size. Taking the smallest such $b$ recovers the ceiling in the question.

## Further reading

[Domino Tiling](https://mathworld.wolfram.com/DominoTiling.html) gives classical enumeration results. Here the count controls the benchmark for a restricted decision tree.

[Lean statements and supporting proofs](../Tiles/Adaptive.lean) · [Reproduce the experiments](../experiments/tiles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
