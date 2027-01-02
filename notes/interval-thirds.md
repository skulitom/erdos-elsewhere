# A Poisson law from two fixed images

**EE-551 · Probabilistic dynamics**

> **For m ≥ 2 choose a uniform single-cycle permutation p of 0,…,3m−1 conditional on p(m) = 0 and p(2m) = 3m−1. Interpolate linearly between consecutive sites. Does the number of integer unit intervals whose third image is still a proper subinterval converge in law to a Poisson variable of mean five?**

## Why five?

Suppose the first image of a gap has length $k$. The $k+1$ integer sites in it have images that must straddle both marked preimages for the gap to finish by the third step. A fresh independent sample on the unit interval would fail with probability

$$2(2/3)^{k+1}-(1/3)^{k+1}.$$

Roughly two first images are expected at each fixed length. Summing gives

$$2\sum_{k\ge1}\bigl(2(2/3)^{k+1}-(1/3)^{k+1}\bigr)=5.$$

The difficult step is controlling simultaneous failures, including cases where the intervals used to test different gaps overlap.

## Sampling without rejection

Contract the two prescribed arrows into blocks, form a uniform circular ordering of the blocks and remaining vertices, then expand. At nine sites the counts for zero through five failures are $145,193,191,128,60,3$ out of 720 cycles. At 768 sites the sample mean over 4,000 trials was 4.9625, with 27 cycles showing no failures. The proposed probability of zero is $e^{-5}$.

## Further reading

[Combinatorial dynamics](https://www.scholarpedia.org/article/Combinatorial_dynamics) describes interval maps via the ordering of their cycles.

[Poisson approximation for large permutation groups](https://arxiv.org/abs/2408.06611) provides related examples of Poisson limits in structured random permutation models.

[Lean statements and supporting proofs](../Intervals/Thirds.lean) · [Reproduce the experiments](../experiments/intervals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
