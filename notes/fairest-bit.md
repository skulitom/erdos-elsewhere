# The fairest bit on average

**EE-051 · Quadratic approximation**

> **After n ≥ 1 independent tosses of a coin of bias x, output a deterministic bit from the total number of heads. Let P(x) be the probability of output one. Must the integral of (P(x)−1/2)² from 0 to 1 be at least 1/(4(2n+1))?**

## A candidate with an exact cost

Use the odd-count rule. Then $1-2P(x)=(1-2x)^n$ by the binomial theorem. Squaring and integrating gives exactly $1/(2n+1)$, four times the conjectured error. Exchanging the output labels gives the same cost.

## Getting rid of the integral

Write $\sigma_i=1$ or $-1$ according to the output at count $i$. Set

$$ W_{ij}=\binom ni\binom nj(i+j)!\,(2n-i-j)!. $$

The beta integral for nonnegative integer exponents, obtained by repeated integration by parts, yields

$$ 4(2n+1)!\int_0^1 (P(x)-1/2)^2\,dx
=\sum_{i=0}^n\sum_{j=0}^n W_{ij}\sigma_i\sigma_j. $$

So the question is exactly whether the integer on the right is always at least $(2n)!$. This is also a weighted cut problem. Put opposite signs on opposite sides and try to maximize the total weight across the cut.

## Verification

Lean uses this denominator-free version. It checks invariance of a pair contribution under complementation, parity at four tosses and all rules at two tosses. The experiment fixes one sign and visits the remaining choices in Gray code order, updating the quadratic form after one sign change. It cross-checks the update against a direct double sum for small sizes.

## Further reading

[Approximation with one-bit polynomials in Bernstein form](https://arxiv.org/abs/2112.09183) gives background on one-bit Bernstein approximants. Here the target is constant and the error is integrated all the way to the endpoints.

[Lean statements and supporting proofs](../Curves/Energy.lean) · [Reproduce the experiments](../experiments/curves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
