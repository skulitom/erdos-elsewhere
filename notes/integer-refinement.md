# The cost of an integer ruler

**EE-143 · Discrete optimization**

> **Split an integer interval of length N at new integer marks until every gap is one. At each gap count m compare the sum of squared lengths with its minimum for m positive integers summing to N. Can all ratios in one sequence be kept at most 16/15 + ε for every ε > 0 and all sufficiently large N?**

## Why parity costs a fifteenth

Write $N=6k$. At $2k$ gaps the best squared cost is $18k$ and the excess $E$ is the sum of $(g-3)^2$ over the gaps $g$. Thus at least $2k-E$ gaps are odd.

At $3k$ gaps the optimum is $12k$ and the excess $F$ is the sum of $(g-2)^2$. Every earlier odd gap has at least one odd descendant. Consequently $F\ge2k-E$, giving

$$ \max\{E/(18k),F/(12k)\}\ge 1/15. $$

## Exact finite search

A minimum for $m$ unconstrained gaps uses only $\lfloor N/m\rfloor$ and $\lceil N/m\rceil$, since transferring one from a larger gap to one shorter by two or more strictly reduces the cost.

For the nested problem record the sorted tuple of lengths. Every future split is possible in any order of the current gaps, so this loses no information. The best worst ratio from a state is the maximum of the current ratio and the minimum value over child states.

| $N$ | 6 | 12 | 18 | 24 | 30 | 36 | 42 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Ratio | 10/9 | 13/12 | 29/27 | 13/12 | 16/15 | 29/27 | 15/14 |

## Further reading

[Efficient Approximations for the Online Dispersion Problem](https://arxiv.org/abs/1704.06823) studies incremental point placement with a separation objective.

[Lean statements and supporting proofs](../Drops/Grid.lean) · [Reproduce the experiments](../experiments/drops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
