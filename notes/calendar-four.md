# One unit of slack

**EE-482 · Polyhedral combinatorics**

> **An n by n nonnegative integer table has every row and column sum equal to d ≥ 1. A calendar of d permutations must send i to j exactly Aᵢⱼ times for every table entry Aᵢⱼ. For all n ≥ 2 can one keep every cumulative pair count at every date t within one of tAᵢⱼ/d, allowing equality?**

## An obstruction in six days

```text
3 1 1 1
1 3 0 2     0123  0123  1302  0312  2013  3120
1 2 3 0
1 0 2 3
```

The calendar attains error one. To see why a strict bound fails, group the days into three consecutive pairs. Each diagonal cell would have to occur once per pair. That leaves one off-diagonal permutation per pair. On the last three vertices the permitted off-diagonal edges form a directed cycle, and vertex zero must be inserted into one of its edges. Hence the off-diagonal permutation is a single four-cycle. Splitting it and the diagonal into two matchings forces one day to be the identity and one the cycle.

By day three each of the three directed edges on the last vertices must have appeared exactly once, since each has quota two. Yet every cycle day contributes **two** of those edges, while an identity day contributes none.

## Generalization

Use $s$ leaves in a directed cycle, $s$ odd and at least three. Give each diagonal quota $s$, each leaf-cycle edge quota $s-1$ and each edge joining the center and a leaf in either direction quota one. In $2s$ days the same pairing argument applies. At day $s$ the leaf edges must have accumulated $s(s-1)/2$ visits, which is not divisible by the contribution $s-1$ of a cycle day.

## Further reading

[Birkhoff's Decomposition Revisited](https://arxiv.org/abs/2011.02752) studies sparse decompositions for scheduling. The ordering of the individual matchings is part of the problem here.

[Lean statements and supporting proofs](../Calendars/Four.lean) · [Reproduce the experiments](../experiments/calendars.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
