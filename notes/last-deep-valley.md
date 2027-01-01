# Missing a very long bar

**EE-247 · Extreme values in persistence**

> **Permute heights 0,…,n−1 on a path. Flood upward, recording a pair (birth,death) whenever two components merge, with the younger minimum dying at the merge height. Omit zero-length pairs and the global minimum. Set n = 2k−1 and let p(k) be the probability in a uniform permutation that every recorded lifetime is strictly less than k−1. Does (log(4^k p(k)))³/k tend to 27π², with natural logarithms?**

## A test using only spans

Give each rank an independent uniform position in $[0,1]$ and read them from left to right. Let $R_m$ be the span of the first $m$ lowest ranks. For $2\le m\le k$, rank $k+m-2$ must lie outside this span. Otherwise one side of that barrier has an oldest minimum other than zero, born by $m-1$ and surviving until at least $k+m-2$. Conversely a long bar born at $x$ requires a barrier of height at least $x+k-1$ between $x$ and zero.

This suggests computing $p(k)$ by averaging $\prod_{m=2}^k(1-R_m)$ over the low positions. Each high position has one independent exclusion.

## A route to the constant

Writing $s=1-R_m$, the space outside the span splits uniformly between its two ends, even after weighting by earlier spans. Adding another low position and weighting by the next outside length gives the operator

$$Kf(s)=(1-s)s f(s)+\frac{2}{s}\int_0^s t^2 f(t)\,dt.$$

The coefficient experiment uses the resulting candidate series

$$1+\sum_{k\ge1}p(k)z^k=\exp\left(z\int_0^1\frac{dt}{1-zt(1-t)}\right).$$

Near $z=4$ from below, the exponent behaves like $2\pi/\sqrt{1-z/4}$. Balancing this against $k(1-z/4)$ predicts the cube-root correction. The script separates the exact small enumeration from floating-point estimates using the series.

## Further reading

[The Fiber of the Persistence Map for Functions on the Interval](https://arxiv.org/abs/1706.06059) studies functions on an interval with a prescribed persistence barcode.

[Lean statements and supporting proofs](../Valleys/Record.lean) · [Reproduce the experiments](../experiments/valleys.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
