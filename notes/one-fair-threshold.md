# Can one quota be enough?

**EE-222 · Power and proportionality**

> **In a uniform random order of voters with positive integer weights wᵢ, total T and largest weight M, let pᵢ(q) be the chance that voter i first brings the running sum to at least q. Must some integer quota 1 ≤ q ≤ T satisfy ∑ᵢ |pᵢ(q) − wᵢ/T| ≤ M/T?**

## A parity obstruction

Take one unit voter and $r$ voters with two votes apiece. Use [the pivotal voter rule](pivots-by-the-prefix.md). At an even quota the unit voter never decides the result. At an odd quota there is exactly one possible position for that voter to be decisive, so the probability is $1/(r+1)$.

The target share $1/(2r+1)$ is strictly between the two. All other voters have equal shares and equal powers. As the signed errors sum to zero, the total absolute error is twice the error for the unit voter. Odd quotas do better, giving

$$2\left(\frac1{r+1}-\frac1{2r+1}\right)=\frac{r}{r+1}\frac{2}{2r+1}.$$

The experiment finds a best quota for each small multiset, even when several quotas tie. Complementary quotas $q$ and $T+1-q$ have the same vector by reversing the order.

## What averaging misses

Averaging all vectors gives the desired shares exactly. This places the target in their convex hull but does not locate a single vector near it. The problem asks for a bound independent of the number of voters.

## Further reading

[Worst-case bounds on power vs. proportion in weighted voting games](https://arxiv.org/abs/2108.09216) compares power indices and weight shares.

[Lean statements and supporting proofs](../Quotas/Window.lean) · [Reproduce the experiments](../experiments/quotas.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
