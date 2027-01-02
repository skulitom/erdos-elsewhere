# A rent for every remainder

**EE-423 · Fair division**

> **Roommate i gets room i. Their other rooms are ranked 1 to n−1 without ties. Nonnegative integer rents p, normalized by min p = 0, are fair if pᵢ−pⱼ ≤ the rank of j for i whenever j ≠ i. Call a ranking profile balanced when the fair vectors are equally numerous in every class of total rent modulo n. For n ≥ 4 is the largest fair-vector count among balanced profiles n!·(1+1/2+⋯+1/(n−1))?**

## The significance of the remainder

For a fixed bill at least $n(n-1)$, a normalized vector can be shifted up to that bill in exactly one way if its total has the right residue, and in no way otherwise. Thus balance has a direct meaning even if the final rents must be nonnegative.

## Two reversals

Number the rooms from 0. Begin with the increasing order without the home room. In the lists for residents 0 and $n-1$ reverse just the last two entries. At four rooms this gives

```text
132   023   013   021
```

The residue counts are $11,11,11,11$. The same recipe gives $50$ per class at five rooms and $274$ at six. These are exactly the [unconstrained candidates](rent-common.md) on one fewer room.

## Further reading

[Fully Polynomial-Time Approximation Schemes for Fair Rent Division](https://arxiv.org/abs/1807.04163) discusses envy-free solutions in rent division with general utility functions.

[Lean statements and supporting proofs](../Rents/Balance.lean) · [Reproduce the experiments](../experiments/rents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
