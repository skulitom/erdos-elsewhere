# Where do two rankings disagree?

**EE-063 · Distances between linear extensions**

> **Choose two independent, uniformly random linear extensions of an n-element partial order with at least one incomparable pair. Score the fraction of incomparable pairs that appear in opposite orders. Is the minimum expected score always attained by two unrelated chains of sizes ⌊n/2⌋ and ⌈n/2⌉?**

## A probability for each pair

Let $M$ be the number of linear extensions and $a_{ij}$ the number with $i$ before $j$. If $I>0$ is the number of incomparable pairs, the expected score is

$$ \frac{1}{I M^2}\sum_{i<j}2a_{ij}a_{ji}. $$

This uses independence of the two rankings and needs no independence between different pairs in one ranking. A comparable pair contributes zero. An antichain gets score $1/2$, the largest possible value.

## Computing the benchmark

For chains A and B of lengths $a,b$, there are $\binom{a+b}a$ equally likely words. The $i$-th A precedes the $j$-th B precisely when the first $i+j-1$ positions contain at least $i$ copies of A. The favorable count is

$$ \sum_{\ell\ge i}\binom{i+j-1}{\ell}\binom{a+b-i-j+1}{a-\ell}, $$

using zero for impossible choices. This gives a direct comparison value at every size.

At lengths two and two the four favorable counts are $3,5,1,3$ out of six. The expected fraction is $7/18$. At lengths one and two it is $4/9$.

## Verification

The experiment uses a dynamic program on the sets of remaining elements, cross-checks the benchmark by the binomial formula and compares fractions with integer arithmetic. Lean cross-multiplies the positive denominators and checks the example on three elements.

## Further reading

[Diametral Pairs of Linear Extensions](https://arxiv.org/abs/0809.1828) studies maximum distance between two legal rankings. This question samples the pair independently and averages a normalized distance.

[Lean statements and supporting proofs](../Orders/Distance.lean) · [Reproduce the experiments](../experiments/orders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
