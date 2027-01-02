# Random erasures on a torus

**EE-488 · Site percolation**

> **On an even n by n torus, n ≥ 4, join sites differing modulo n by ±(1,0), ±(0,1) or ±(1,−1). Initially mark even-even sites negative and the rest positive. Independently flip each sign with probability p. Is the expected number of connected same-sign regions, counting both signs, strictly decreasing for 0 ≤ p ≤ 1/2?**

## Fixed counts can mislead

With exactly seven changes on the four-by-four torus, the average number of regions is about 2.281. With eight it rises to about 2.288. Yet after independent flips the four-by-four expectation, in terms of $u=p(1-p)$, is

$$5-16u+14u^2+24u^3+31u^4-104u^5+220u^6-240u^7+90u^8.$$

The experiment derives it by enumerating all subsets. It certifies a negative derivative in $u$ throughout $[0,1/4]$ by checking the signs of its Bernstein coefficients after rescaling.

## Why stop at one half?

Flipping the complementary subset reverses every final sign. This preserves all connected regions. Consequently the expectation is symmetric about one half. On a torus some contours wind all the way around, so the statistic is defined directly in terms of regions.

## Further reading

[Patchworking real algebraic varieties](https://arxiv.org/abs/math/0611382) gives background on Viro patchworking. This question uses a finite sign model with a fixed triangular mesh.

[Lean statements and supporting proofs](../Contours/Torus.lean) · [Reproduce the experiments](../experiments/contours.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
