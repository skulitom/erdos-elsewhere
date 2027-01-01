# The last bare stretch

**EE-116 · Random coverings**

> **On a cycle of n sites choose k distinct centers uniformly in order and give them radii 0 through k−1. Let L be the longest cyclic run of uncovered sites, zero if none. As k tends to infinity with k exp(−k²/n) tending to λ in (0,∞), does P(kL/n ≤ x) tend to exp(−λ exp(−x)) for every x ≥ 0?**

## Why count gaps instead of sites?

Write $F(b)$ for the probability that $b$ specified consecutive sites are all bare. There are on average

$$ n\big(F(b)-F(b+1)\big) $$

starts of bare runs of length at least $b$. Subtract the cases where the preceding site is bare as well. This identity uses rotation symmetry alone, provided at least one site is covered.

For independent uniform centers the forbidden sites for radius $i$ form a block of length $2i+b$, capped at $n$. When $b=1+\lfloor xn/k\rfloor$, approximating the product suggests $F(b)\sim(\lambda/k)e^{-x}$. The subtraction above suggests about $\lambda e^{-x}$ long runs.

## Two dependencies

The actual sampling law forbids a repeated center. Ignoring this restriction globally is costly, since $k^2/n$ grows like $\log k$. Nearby possible starts of long runs also have strongly overlapping forbidden regions. To get the proposed law, one could study joint probabilities for several starts, separating the configurations where two of them are close.

At $x=0$ the formula predicts complete coverage with limiting probability $e^{-\lambda}$. The script enumerates small injections and estimates the distribution at larger sizes with a fixed random seed. Lean measures the event by asking every start to encounter a covered site within the permitted offset.

## Further reading

[Random burning of the Euclidean lattice](https://arxiv.org/abs/2509.02562) studies random seeding on discrete tori. Here all centers are sampled without replacement, whether or not a site has already been reached.

[Lean statements and supporting proofs](../Gardens/Gaps.lean) · [Reproduce the experiments](../experiments/gardens.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
