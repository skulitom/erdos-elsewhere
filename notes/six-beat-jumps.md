# One orbit with small changes of height

**EE-281 · Cyclic permutations**

> **For every odd n ≥ 3, can one arrange 0,…,n−1 as h₀,…,hₙ₋₁ with h₀ = 0 so that i ↦ i+hᵢ modulo n fixes 0 and cycles through all other indices, while consecutive heights including the last and first differ by at most six in ordinary absolute value?**

## Throw order and landing order

At beat $i$ a throw of height $a$ lands $a$ beats later. Zero represents a rest. Hence the schedule $0,1,5,7,2,3,8,6,4$ has landing residues

$$0,2,7,1,6,8,5,4,3.$$

Following the landing map from beat one gives the circuit $1,2,7,4,6,5,8,3,1$. It is the changes along the original schedule that are bounded by five here.

## Why odd?

The sum of the heights must vanish modulo $n$ because the list of landing positions is a permutation. With each height used once this requires odd $n$. At these lengths taking $h_i=i$ avoids collisions but produces a large final jump. The search builds a prefix with distinct destinations and rejects any cycle closed before the last active beat.

## Further reading

[Counting the Number of Site Swap Juggling Patterns with Respect to Particular Ceilings](https://arxiv.org/abs/0804.2229) studies the enumeration of patterns with constraints on throw heights.

[Lean statements and supporting proofs](../Juggling/Six.lean) · [Reproduce the experiments](../experiments/juggling.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
