# A whole side grows

**EE-334 · Nonlinear potential theory**

> **On {0,…,2n}² use positive radii. At each interior site impose x²(a+b+c+d) = ab(c+d)+cd(a+b), with x its radius and a,b,c,d the four side neighbors. Give every site on the top edge radius T and the rest of the boundary radius one. If R(n,T) is the center radius, are there λ > 1 and C > 0 such that R(n,T)/λ^n approaches C for all large n and then all sufficiently large T depending on n?**

## One site versus a wall

With one interior site and neighbors $T,1,1,1$ we have $R^2=(3T+1)/(T+3)$. Thus an arbitrarily large top radius leaves $R<\sqrt3$. Can the limiting response remain finite on each larger grid yet grow geometrically with its size?

| $n$ | 1 | 2 | 4 | 8 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Center at $T=10^{24}$ | 1.7321 | 2.2947 | 4.2383 | 14.9279 | 28.1197 | 38.6076 | 53.0156 |

## Order of limits

For each tolerance we first choose a size threshold. For each larger size we can then choose its own contrast threshold. This matters because for any fixed $T\ge1$ the maximum principle bounds every radius by $T$. Dividing by $\lambda^n$ at fixed contrast would always yield zero in the limit. Compare [a single boundary site](circle-pulse.md) and [two sides with a notch](circle-notch.md).

## Further reading

[Bücking, Approximation of conformal mappings by circle patterns](https://arxiv.org/abs/0806.3833) develops radius equations and comparison methods for circle patterns.

[Lean statements and supporting proofs](../Radii/Wall.lean) · [Reproduce the experiments](../experiments/radii.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
