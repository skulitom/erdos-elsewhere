# The best places to test a midpoint

**EE-240 · Extremal approximation**

> **Let N = 2^r, r ≥ 1. Choose r distinct integer radii from 1 through N/2, other than the set of powers of two. Must there be real values f(0),…,f(N) with endpoints zero satisfying 2f(i) ≤ 2 + f(i−d) + f(i+d) at every chosen radius d wherever defined, yet exceeding (6r + 2(1−(−1/2)^r))/9 somewhere?**

## A design problem

Compare radii $\{1,2,4\}$ on eight intervals with $\{1,3,4\}$. Iterating the lower construction of [EE-239](uneven-tent.md) three times for the second set already produces a value above $9/4$. The competitor can impose some stronger individual inequalities and still do worse overall.

## Certifying a loss

If radius one is missing, put an arbitrarily large positive spike at position one and zero elsewhere. The spike is never a tested center. For the remaining designs, iterate from zero and stop the instant one entry crosses the proposed threshold. This procedure only needs a finite witness for each competing set. The test with all designs at $r=5$ considers $\binom{16}5=4368$ choices, including the distinguished one.

## Further reading

[A general theory of almost convex functions](https://arxiv.org/abs/math/0101262) places restricted convex combinations in a wider setting.

[Lean statements and supporting proofs](../Tents/Design.lean) · [Reproduce the experiments](../experiments/tents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
