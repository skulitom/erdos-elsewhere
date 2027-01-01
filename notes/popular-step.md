# A popular first step

**EE-074 · Probabilistic geometry**

> **Travel from (0,0) to (n,n) by positive integer steps (a,b) with strictly increasing slopes b/a. A longest route maximizes the number of steps. For each n ≥ 1, choose a longest route uniformly. Is some first step taken with probability at least 2/7?**

## Four votes out of fourteen

The complete count for $n=6$ is as follows.

| First step | (2,1) | (3,1) | (3,2) | (4,1) | (4,3) | (4,2) |
| --- | --- | --- | --- | --- | --- | --- |
| Frequency | 4 | 4 | 2 | 2 | 1 | 1 |

Four steps would require total coordinate sum at least twelve. At equality one must take $(1,1),(2,1),(1,2)$ and one of $(3,1),(1,3)$. Neither last choice reaches the diagonal. So it suffices to count triples. Examples with the same first step are $(2,1),(1,1),(3,4)$ and $(2,1),(2,2),(2,3)$.

## Check the count another way

Process coprime directions from steepest to shallowest. For each endpoint store the largest number of steps attainable so far and how many routes attain it. When taking a positive multiple of the next direction, that step becomes the new first step. It replaces the old best if longer, and adds to the count if tied.

The script cross-checks this calculation against direct generation. The Lean statement uses a duplicate-free list containing exactly the maximizing routes. For positive $n$ it is finite because all coordinates are positive, and nonempty because a one-step route exists.

## Further reading

[On the Number of Lattice Convex Chains](https://discreteanalysisjournal.com/article/1013-on-the-number-of-lattice-convex-chains) addresses how many convex chains have prescribed parameters. We ask how uneven the first-step frequencies are among maximizers.

[Lean statements and supporting proofs](../Chains/First.lean) · [Reproduce the experiments](../experiments/chains.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
