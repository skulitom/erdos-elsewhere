# Averaging over rest locations

**EE-283 · Log-concavity**

> **Take words h of length n ≥ 2 on 0,…,M with sum bn such that i ↦ i+hᵢ modulo n permutes the beats. Assume 2 ≤ b < M. Let Cₖ count such words with exactly k zeros and let Dₖ = Cₖ/binom(n,k). Must Dₖ² > Dₖ₋₁ Dₖ₊₁ whenever 0 < k < n and both neighbors are positive?**

## Average before comparing

For two balls, ceiling four and length four there are $11,16,6$ schedules with zero, one and two rests. Their average counts per placement are $11,4,1$. The raw polynomial $11+16x+6x^2$ has negative discriminant. An argument that requires all its zeros to be real would fail even here.

The lower bound on the number of balls matters. For one ball, ceiling three and length three, the counts are $1,3,3$, so all three averages are equal.

## Integer test

Cross-multiplying binomial coefficients replaces the proposed comparison by

$$k(n-k)C_k^2>(k+1)(n-k+1)C_{k-1}C_{k+1}.$$

The experiment keeps a counter of rests on a walk of the kind used in [EE-282](where-to-rest.md). Here the states are the $b$-element subsets of the offsets from zero through $M-1$.

## Further reading

[Counting the Number of Site Swap Juggling Patterns with Respect to Particular Ceilings](https://arxiv.org/abs/0804.2229) studies the enumeration of patterns with constraints on throw heights.

[Lean statements and supporting proofs](../Juggling/Density.lean) · [Reproduce the experiments](../experiments/juggling.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
