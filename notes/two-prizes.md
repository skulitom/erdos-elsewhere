# How far apart should two prizes be?

**EE-078 · Asymptotic probability**

> **The n distinct ranks 0 to n−1 arrive in uniformly random order. You know n and see only relative ranks so far. At each arrival, accept it and stop or reject it forever. You must take the last if still waiting. For each n ≥ 2, choose two different winning final ranks to minimize the optimal probability of success. Must their separation be of order n^(1/3)√(log n), with universal positive upper and lower constants for every minimizing pair?**

## A trade-off near the center

Choose the pair before the order is drawn and tell the observer both winning ranks. The observer is free to optimize for that pair. Allowing the observer to aim for only one of them would change the game.

The [conditional reward](target-blocks.md) is a sum of the two single-rank rewards. Concentrating them near the same observed relative rank can raise their sum above the continuation value. Spreading them out can avoid this effect. But very wide spacing pushes at least one target toward an edge.

| Arrivals | One minimizing pair | Separation |
| --- | --- | --- |
| 16 | 5, 9 | 4 |
| 32 | 13, 18 | 5 |
| 64 | 27, 34 | 7 |
| 128 | 57, 67 | 10 |

The experiment compares the exact number of winning permutations. Reflecting all ranks preserves the value, so only one orientation of each pair needs to be searched.

## A scale to challenge

With $r$ arrivals still hidden, the number of them ranked above a central candidate fluctuates on a scale comparable to $\sqrt r$ when $r$ is small relative to $n$. A band of this many ranks has roughly $\sqrt r/n$ chance of being encountered at one time near the end. Balancing $r\sqrt r/n$ at constant size suggests a window of $n^{2/3}$ arrivals, with rank noise of order $n^{1/3}$.

A Gaussian tail heuristic suggests a further factor $\sqrt{\log n}$ if the overlap must be polynomially small. This is a reason to ask about the factor. It is not evidence of a limiting constant. In Lean, $2^r\le n<2^{r+1}$ defines a dyadic index, and the comparison is raised to the sixth power.

## Further reading

[Optimal selection of the k-th best candidate](https://arxiv.org/abs/1701.00052) analyzes selection of a single final rank. Here the two target events are disjoint, but their conditional rewards can overlap at an observation.

[Lean statements and supporting proofs](../Stopping/Switch.lean) · [Reproduce the experiments](../experiments/stopping.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
