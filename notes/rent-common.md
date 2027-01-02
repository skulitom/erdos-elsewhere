# Everyone has the same backup list

**EE-421 · Mathematical economics**

> **Roommate i gets room i. Their other rooms are ranked 1 to n−1 without ties. Nonnegative integer rents p, normalized by min p = 0, are fair if pᵢ−pⱼ ≤ the rank of j for i whenever j ≠ i. Is the maximum number of fair vectors over all rankings n!·(1+1/2+⋯+1/n), attained precisely by deleting each person's own room from one common list, for every n ≥ 2?**

## Why normalization works

Give each person value zero for their own room and value $-r$ for their $r$th alternative. Net value subtracts rent. Subtracting the smallest rent from every room preserves all comparisons. Comparing with any cheapest room gives $p_i\le n-1$, so the finite box in Lean covers all possibilities.

## A shared list

If everyone starts from the order 0, 1, 2, the three lists after deleting the home rooms are 12, 02 and 01. Of the eleven fair vectors, seven have entries only 0 and 1. The four remaining ones are

```text
102   120   210   220
```

The proposed numbers $H(n)$ satisfy $H(n+1)=(n+1)H(n)+n!$. Is there a way to remove a room while keeping track of how many price vectors collapse together?

## Further reading

[Fully Polynomial-Time Approximation Schemes for Fair Rent Division](https://arxiv.org/abs/1807.04163) discusses envy-free solutions in rent division with general utility functions.

[Lean statements and supporting proofs](../Rents/Common.lean) · [Reproduce the experiments](../experiments/rents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
