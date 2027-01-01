# Nest every upper arch

**EE-121 · Planar combinatorics**

> **Pair 2n ordered dots by noncrossing arches above the line. Draw a uniform noncrossing matching below. For every t, is the probability of at most t loops in the union maximized by the completely nested upper matching?**

## Hold one drawing fixed

Number dots from zero. Each dot has one arch of each color. Follow the colors alternately until returning to the start. A pair matched the same way on both sides forms a loop of length two.

For ten dots there are 42 choices for the lower matching.

| Upper matching | 1 loop | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Nested | 10 | 16 | 11 | 4 | 1 |
| Adjacent pairs | 1 | 10 | 20 | 10 | 1 |

The three-loop comparison favors adjacent pairs. If we include all outcomes through three loops, nesting wins 37 to 31.

## Two ways to count

The script matches the first dot, recurses on the inside and outside of that arch, and keeps one upper drawing from each cyclic orbit. Rotating both drawings preserves every component, and permutation of the lower choices preserves uniformity. It still counts **all** lower matchings for each representative.

Lean counts a dot just when it is the smallest dot encountered by alternating through a complete component. After $j$ pairs of steps, also check the next single step. This visits both halves of the alternating cycle. The proof that reversal is a legal matching uses the fact that there are evenly many dots.

## Further reading

[Components in meandric systems and the infinite noodle](https://arxiv.org/abs/2201.11572) studies component counts in a random pair of noncrossing matchings.

[Lean statements and supporting proofs](../Meanders/Rainbow.lean) · [Reproduce the experiments](../experiments/meanders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
