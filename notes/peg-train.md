# One ball per bin

**EE-461 · Deterministic transport**

> **From one top bin drop t balls through n rows of pegs. A ball at bin j goes to j or j+1 on the next row. Each peg alternates between those directions, always starting with j+1. Let T(t) be the first depth where the rightmost t bins contain one ball each. Does (2t − T(t))/√t tend to 1 as t grows?**

## Watch from the right edge

In coordinates counting **left** from the rightmost bin, a pile of size $a$ keeps $\lceil a/2\rceil$ and passes $\lfloor a/2\rfloor$ to the next bin. A nonempty bin stays occupied. The weighted sum of positions increases at every nonstationary step and is bounded by $t(t-1)$ since the occupied bins form an initial segment. Hence a first such depth exists.

Four balls evolve as follows in these moving coordinates.

```text
4
2 2
1 2 1
1 1 2
1 1 1 1
```

## A second scale

For 100 balls the deficit from twice the population is 11. At 500 it is 23 and at 2000 it is 45. The proposed limit concerns the leading coefficient of that correction. The formal statement includes the existence of a first depth for every sufficiently large population.

## Further reading

[Deterministic Random Walks on the Integers](https://arxiv.org/abs/math/0602300) studies discrepancy for rotors on the line. Here the levels use fresh pegs, with a single source at the top.

[Lean statements and supporting proofs](../Pegs/Train.lean) · [Reproduce the experiments](../experiments/pegs.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
