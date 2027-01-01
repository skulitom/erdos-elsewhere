# Change direction every round

**EE-146 · Products of projections**

> **A sweep of an n-vertex path replaces the two endpoint values of each edge by their mean once, in any order. For every prescribed list of t sweeps, possibly all different, is there a zero-sum input of positive squared energy retaining at least cos(π/n)^(4t) of its energy?**

## A candidate slow rate

For the path of four vertices the vector $(1,0,-1/2,-1/2)$ is halved by the order $0,1,2$. Thus repeating that order $t$ times leaves a fraction $4^{-t}$ of this vector's squared energy. This agrees with $\cos^{4t}(\pi/4)$.

For a general path, consider sweeping the even-indexed edges together and then the odd ones. Each group projects onto vectors constant across the indicated pairs. The angle between these two spaces after removing constant vectors suggests testing the cosine of $\pi/n$.

## Why one sweep is insufficient

Even if the best possible one-sweep bound were known, a slow input for one round may be bad for the next. The numerical experiment instead forms every product of two sweeps through eight vertices, up to swapping disjoint edges within a sweep. It estimates the largest surviving energy for each product.

| Vertices | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- |
| Smallest estimate | 0.1250 | 0.2735 | 0.3935 | 0.4938 | 0.5753 |
| Proposed floor | 0.0625 | 0.1835 | 0.3164 | 0.4342 | 0.5308 |

Lean checks the four-vertex vector and how concatenating edge lists composes updates.

## Further reading

[Paving the Way for Consensus](https://arxiv.org/abs/2110.14609) studies convergence of averaging protocols on graphs.

[Lean statements and supporting proofs](../Sweeps/Switching.lean) · [Reproduce the experiments](../experiments/sweeps.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
