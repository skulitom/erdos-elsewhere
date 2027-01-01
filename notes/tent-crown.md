# The tallest dyadic peak

**EE-237 · Real analysis**

> **On the integers 0 through N, take real values f with both endpoints zero. Require 2f(i) ≤ 2 + f(i−d) + f(i+d) whenever d is a power of two and both neighbors exist. For N = 2^r with r ≥ 1, is the largest achievable value of any f(i) exactly (6r + 2(1−(−1/2)^r))/9?**

## Start with the forced midpoints

At the center the height is at most one. At the quarter points it is at most $1+1/2$. Continue recursively, giving the midpoint of each remaining interval one plus the average of the two endpoint bounds. By induction this is an upper envelope for every admissible function. On eight intervals, multiplying heights by four, the envelope is

$$0,\ 7,\ 6,\ 9,\ 4,\ 9,\ 6,\ 7,\ 0.$$

## Shift the center

The construction used only seven of the available tests. For example the radius-two test centered at three also has to hold. At grid coordinate $x=i/N$, the envelope can be written as a sum of triangular waves

$$2\sum_{j=0}^{r-1}\operatorname{dist}(2^j x,\mathbb Z).$$

The experiments find peaks at the indices nearest to $N/3$ and $2N/3$. Alternating binary digits suggest the correction term in the formula. A solution should justify global maximality as well as admissibility.

## Further reading

[Extremal Approximately Convex Functions and Estimating the Size of Convex Hulls](https://arxiv.org/abs/math/9807107) studies extremal functions under approximate midpoint inequalities.

[Lean statements and supporting proofs](../Tents/Peaks.lean) · [Reproduce the experiments](../experiments/tents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
