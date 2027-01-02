# How many opinions survive?

**EE-401 · Bounded confidence dynamics**

> **Start with one or two people at each integer opinion 0,…,n−1. Each round, everyone simultaneously takes the mean of all opinions within distance one of their own, counting people separately and including themselves. Among all starts on n ≥ 3 sites, is the largest number of distinct opinions once movement stops ⌊(2n−1)/3⌋?**

## A line that breaks almost immediately

The digits in 22122122 count people, from the leftmost site to the rightmost. Their eight updated positions after one round are

$$ \tfrac12,\ \tfrac45,\ 2,\ \tfrac{16}5,\ \tfrac{19}5,\ 5,\ \tfrac{31}5,\ \tfrac{13}2. $$

Every gap greater than one is permanent. Opinions on the left of such a gap can only move within their own convex hull, and similarly on the right. The second round leaves the five values $13/20,2,7/2,5,127/20$.

## Counting distinct positions

A configuration is stationary exactly when any two different opinions are more than one apart. Otherwise take the smallest opinion with a different neighbor. It must rise. In the Lean definition each list entry represents all people at one original site. It is duplicated for the average if that site started with two people. Multiplying the common denominator by the factorial of the population at each step makes every division exact.

The example suggests alternating isolated sites with pairs. The upper bound must also account for gaps created much later, after the original weights have been rearranged into new groups.

## Further reading

[The Hegselmann–Krause dynamics for equally spaced agents](https://arxiv.org/abs/1406.0819) studies the single-occupancy starting configuration on the line.

[Lean statements and supporting proofs](../Voices/Camps.lean) · [Reproduce the experiments](../experiments/voices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
