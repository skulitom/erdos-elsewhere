# The price of a shallow landscape

**EE-339 · Reversible chains**

> **Label m sites of a 2m-cycle + and m sites −. A walk steps clockwise with probability 2/3 at + and 1/3 at −, and otherwise steps counterclockwise. Let K be the mean number of steps to first hit a target when start and target are independent stationary draws, counting zero for a match. If H is the maximum absolute excess of one sign over the other on any contiguous cyclic arc, is 2(H+1)K ≥ 3m²−1 for every m ≥ 2?**

## One number for all arcs

In the [electrical representation](single-drift.md) every arc sum is the difference of the endpoint heights. A wrapping arc works the same way because the total increment is zero. Thus $H$ is simply the range of the height list, and the ratio of the largest to the smallest conductance is $2^H$.

For alternating signs $H=1$. The exact averages for $m=2,3,4,5,6$ are $11/4,13/2,47/4,37/2,107/4$, giving equality throughout. With one block per sign at $m=4$ the range becomes four and $K=97/10$, so the left side is 97 against 47.

## What the inequality would buy

A bound $K\le A m$ would force $H\ge (3m^2-1)/(2Am)-1$. In particular a chain of many short, equally deep valleys cannot achieve linear search time under this conjecture. The maximization problem in [EE-338](double-drift.md) shows why large imbalance alone need not guarantee speed.

## Further reading

[The Role of Kemeny’s Constant in Properties of Markov Chains](https://arxiv.org/abs/1208.4716) relates mean hitting times to resistance and Kemeny’s constant.

[Lean statements and supporting proofs](../Drifts/Range.lean) · [Reproduce the experiments](../experiments/drifts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
