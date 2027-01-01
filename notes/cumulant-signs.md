# How many sign words fit in a line?

**EE-306 · Algebraic combinatorics**

> **Put mass p/2 at each of −1 and 1 and mass 1−p at zero. For 0 < p < 1 let r_j(p) be the coefficient of u^j in M(z)−1 expressed in u = z M(z)², where M(z) = 1 + pz/(1−z). For each N ≥ 2, do the signs of r₂,…,r_N realize exactly 1 + N(N−1)/2 different words when parameters giving a zero are omitted?**

## From a law to polynomials

Use the three-point competitor in [EE-305](free-envelope.md). Lagrange inversion gives

$$r_j(p)=-\frac{[z^j]M(z)^{1-2j}}{2j-1}
=\frac{p}{2j-1}\sum_{i=0}^{j-1}(-p)^i
\binom{2j+i-1}{i+1}\binom{j-1}{i}.$$

Lean names the sum $P_j$. The positive factor does not affect signs. The total degree from $j=2$ to $N$ is $\binom N2$, so the requested count is an upper bound. Equality would force every polynomial to have all its roots simple and interior, none shared between orders. Even then, one has to exclude a return to an earlier word.

## Seven witnesses

For $N=4$ the numerators below use a common denominator of 64. The three columns of signs read in increasing order of $j$.

| Numerator | 1 | 9 | 15 | 25 | 33 | 41 | 45 |
|---|---|---|---|---|---|---|---|
| Word | +++ | ++− | +−− | +−+ | −−+ | −++ | −+− |

At $N=16$ the experiment evaluates all interior multiples of $1/8192$ with integer arithmetic. Finding all 121 words certifies the count without numerical root isolation.

## Further reading

[Speicher, Lecture Notes on Free Probability Theory](https://arxiv.org/abs/1908.08125) develops free cumulants and their relation to moments.

[Lean statements and supporting proofs](../Cumulants/Signs.lean) · [Reproduce the experiments](../experiments/cumulants.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
