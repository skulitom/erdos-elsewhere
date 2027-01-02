# The price of a fair coin

**EE-412 · Asymptotic analysis**

> **Divide a quarter turn into n nonnegative gaps summing to 1. Independently erase each interior boundary with probability 1/2. Within each resulting block add the gaps to get x, then multiply cos²(πx/2) over blocks. For the maximum mean product Mₙ over all divisions and d = π/2, does n²(Mₙ−1+3d²/n) tend to 6d²+9d⁴/2?**

## The two ends matter

Let $S$ be the sum of squared block angles after erasures. Two original gaps $i,j$ belong to the same block with probability $2^{-|i-j|}$. Thus for an original gap vector $g$,

$$ \mathbb E S=\sum_{i,j} g_i g_j\,2^{-|i-j|}. $$

Try weights $2,1,\ldots,1,2$ divided by $n+2$. Every row of the displayed kernel against the unnormalized weights gives 3 by two finite geometric sums. This makes $\mathbb E S=3/(n+2)$.

## Two sources for the correction

At small angles the product starts with $1-d^2 S+d^4 S^2/2$, with an additional fourth-power sum coming from the expansion of log cosine. Expand $3/(n+2)$ and replace $\mathbb E S^2$ provisionally by $9/n^2$. This suggests the two terms in the question. The script evaluates the trial exactly up to floating point roundoff by conditioning on the first surviving boundary.

One needs to control rare long blocks and rule out better designs with a few unusually large initial gaps. The target in Lean sandwiches the optimum using feasible lower values and upper bounds for every division.

## Further reading

[Classical and Quantum Analysis of Light Transmission Through Polarizing Filters](https://arxiv.org/abs/2409.16520) discusses transmission through sequences of polarizers.

[Lean statements and supporting proofs](../Polarizers/Coin.lean) · [Reproduce the experiments](../experiments/polarizers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
