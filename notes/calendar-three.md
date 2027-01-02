# Never a full meeting late

**EE-481 · Matrix rounding**

> **An n by n nonnegative integer table has every row and column sum equal to d ≥ 1. A calendar of d permutations must send i to j exactly Aᵢⱼ times for every table entry Aᵢⱼ. For n = 3 can one always choose the calendar so that in every prefix of t days the number of occurrences of each pair (i,j) differs from tAᵢⱼ/d by strictly less than one?**

## Rounding with a memory

At an integer target the cell must match it exactly. At a fractional target either adjacent integer will do. Going from one rounded table to the next must add a permutation matrix, so rounding each date independently leaves a compatibility problem.

For example, use the following quotas and read each day as the images of $0,1,2$.

```text
2 1 1
2 1 1      012   201   021   102
0 2 2
```

Every cell is within $3/4$ throughout. On the first day row two takes one of the last two columns, so one of the other rows must use a cell with quota one. This forces error $3/4$ immediately.

## Search

The state is the remaining table. When a cell is about to fall a full unit behind, the next permutation must include it. The script tries every permitted permutation with caching. It sorts the rows and fixes a decreasing first row to avoid retesting many relabelings. See [EE-482](calendar-four.md) for the four-row obstruction.

## Further reading

[Birkhoff's Decomposition Revisited](https://arxiv.org/abs/2011.02752) studies sparse decompositions for scheduling. The ordering of the individual matchings is part of the problem here.

[Lean statements and supporting proofs](../Calendars/Three.lean) · [Reproduce the experiments](../experiments/calendars.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
