# Return at one circuit’s length

**EE-340 · Heat kernels**

> **Label m sites of a 2m-cycle + and m sites −. A walk steps clockwise with probability 2/3 at + and 1/3 at −, and otherwise steps counterclockwise. Start uniformly. Let P_m be the largest possible probability of being back at the initial site after exactly 2m steps, optimizing over all placements. Does P_m log₂(m) tend to one?**

## Count tickets

At each step choose one of three equally likely tickets. Two send the walker in the favored direction. For every starting site count the ticket strings of length $2m$ that return there, then add the counts. The denominator is $2m\cdot3^{2m}$. Equivalently the probability is the trace of the transition matrix to power $2m$ divided by $2m$.

## How many regions?

With $2m=48$ sites, compare words made of $d$ pluses then $d$ minuses repeated around the ring.

| $d$ | 1 | 2 | 3 | 4 | 6 | 8 | 12 | 24 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Trace | 5.841 | 6.277 | 7.347 | 8.154 | 7.324 | 5.900 | 4.088 | 2.207 |

A region of height $d$ has conductance contrast $2^d$. If the walk mixes within each of $m/d$ regions but rarely passes between them, each region could contribute about two to the even-time trace because the ring is bipartite. Balancing the observation time against $2^d$ suggests $d$ near $\log_2 m$. The table only compares selected periodic words. The claim permits arbitrary arrangements. Lean uses the integer part of the logarithm, which gives the same limit.

## Further reading

[The need for speed](https://arxiv.org/abs/1109.0832) studies how the placement of biased sites changes a walk on the integer line.

[Lean statements and supporting proofs](../Drifts/Return.lean) · [Reproduce the experiments](../experiments/drifts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
