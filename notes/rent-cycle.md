# The smallest space of rents

**EE-422 · Extremal combinatorics**

> **Roommate i gets room i. Their other rooms are ranked 1 to n−1 without ties. Nonnegative integer rents p, normalized by min p = 0, are fair if pᵢ−pⱼ ≤ the rank of j for i whenever j ≠ i. Is the minimum number of fair vectors over all rankings the coefficient of xⁿ in (1+x+x²+x³)ⁿ for every n ≥ 3?**

## A four-step walk

Arrange the rooms around a circle. For each person list alternatives by offsets $+1,-1,+2,-2,\ldots$ from their own, skipping repeats. The immediate comparisons give

$$ -1\le p_{i+1}-p_i\le2. $$

They already imply the rest. Moving forward $k$ steps can lower the price by at most $k$, while moving backward $k$ steps can lower it by at most $2k$. These fit the assigned ranks $2k-1,2k$, using the earlier occurrence at the antipode.

Each cyclic sequence of increments summing to zero recovers a unique normalized rent vector. Adding 1 to each increment gives the coefficient in the question.

## What has to be shown?

Every profile admits all $2^n-1$ binary vectors other than the all-ones vector. The circular example has many more. A sharp lower bound must explain why even a very different set of rankings leaves that much freedom.

## Further reading

[Fully Polynomial-Time Approximation Schemes for Fair Rent Division](https://arxiv.org/abs/1807.04163) discusses envy-free solutions in rent division with general utility functions.

[Lean statements and supporting proofs](../Rents/Cycle.lean) · [Reproduce the experiments](../experiments/rents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
