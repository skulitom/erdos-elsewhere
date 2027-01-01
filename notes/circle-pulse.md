# A nonlinear point source

**EE-335 · Discrete conformal geometry**

> **On {0,…,2n}² use positive radii. At each interior site impose x²(a+b+c+d) = ab(c+d)+cd(a+b), with x its radius and a,b,c,d the four side neighbors. Set just the top midpoint to T and the rest of the boundary to one. Let h average its four neighbors inside, with boundary one at that midpoint and zero elsewhere. Does log(radius)/h approach a single constant in (2.49,2.50) uniformly on the middle square [n/2,3n/2]² for all large n and then all sufficiently large T depending on n?**

## Why divide by a harmonic function?

At the all-ones solution write the center radius as $1+tu$ and its neighbors as $1+ta,\ldots,1+td$. The linear term of the left side minus the right side is $2t(4u-a-b-c-d)$. Thus a small pulse propagates like an ordinary discrete harmonic function. The same linearization holds in logarithmic coordinates.

The question concerns the opposite regime of a very large pulse. Does it still look harmonic at a distance, with a finite effective strength? All ratios below are numerical estimates at $T=10^{30}$. Rows and columns start at zero.

| $n$ | $(n,n)$ | $(n/2,n)$ | $(n,n/2)$ |
|---|---:|---:|---:|
| 4 | 2.45710 | 2.46496 | 2.45622 |
| 8 | 2.48431 | 2.48527 | 2.48406 |
| 12 | 2.48960 | 2.48997 | 2.48949 |
| 20 | 2.49234 | 2.49247 | 2.49230 |

These three sample sites cannot establish uniformity. The proposed interval for the constant is a numerical guess. See [EE-333](two-large-circles.md) for the radius equation and its uniqueness argument.

## Further reading

[Bücking, Approximation of conformal mappings by circle patterns](https://arxiv.org/abs/0806.3833) develops radius equations and comparison methods for circle patterns.

[Lean statements and supporting proofs](../Radii/Pulse.lean) · [Reproduce the experiments](../experiments/radii.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
