# The price of banning a sixth pattern

**EE-483 · Sparse decompositions**

> **An n by n nonnegative integer table has every row and column sum equal to d ≥ 1. A calendar of d permutations must send i to j exactly Aᵢⱼ times for every table entry Aᵢⱼ. Set n = 3. Minimize the maximum of |count through day t − tAᵢⱼ/d| over pairs and prefixes. If the calendar may use at most five distinct daily permutations, can this minimum increase by at most 1/3?**

## Where five comes from

Each of the three even permutations of three letters contributes one entry per row and column. Their sum is the all-ones matrix. The three odd permutations give the same sum. If a calendar uses all six, subtract the smallest even multiplicity from each even count and add it to each odd count. The table is unchanged and at least one pattern disappears. This operation gives no control over intermediate dates.

## A gap of five sixteenths

For the table in the question, here are attaining sequences written as images of $0,1,2$.

```text
021 102 210 021 102 021 201 012 120 201 021 102 021 210 102 021
012 201 120 021 021 102 201 012 120 021 102 201 021 012 120 201
```

The second sequence never uses 210. The experiment tests **every** possible choice of omitted permutation by tracking the set of used patterns. It also rules out scaled error eight in the unrestricted case and thirteen under the five-pattern cap.

## Further reading

[Exact minimum Birkhoff decompositions of doubly stochastic matrices with finite precision](https://arxiv.org/abs/2610.25837) studies the number of terms in a decomposition. Here their order also matters.

[Lean statements and supporting proofs](../Calendars/Variety.lean) · [Reproduce the experiments](../experiments/calendars.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
