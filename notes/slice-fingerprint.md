# Can one volume reveal the normal?

**EE-320 · Discrete geometry**

> **In [−1/2,1/2]^n consider normals with n distinct integer coordinates in 1,…,2n. Require the coordinates to increase and have gcd one. Is there an absolute C > 1 such that for n ≥ 3 any two different allowed normals have squared central section volumes differing by at least C^(−n)?**

## A finite resolution question

Multiplying every coordinate by two leaves the section unchanged. Thus even with the small coefficient budget, $(1,2,\ldots,n)$ and $(2,4,\ldots,2n)$ force a tie unless that ambiguity is removed. Increasing order removes coordinate permutations.

In four dimensions $(1,4,5,6)$ and $(1,5,6,7)$ give squared volumes $36517/21600$ and $3578677/2116800$. Their difference is just $11/2116800$.

## How small is small?

| Dimension | Primitive directions | Smallest gap in squared volume |
|---|---:|---:|
| 6 | 923 | $1.06\cdot10^{-7}$ |
| 7 | 3,431 | $1.24\cdot10^{-9}$ |
| 8 | 12,869 | $1.03\cdot10^{-10}$ |
| 9 | 48,619 | $1.30\cdot10^{-11}$ |

By [inclusion-exclusion](wide-cube.md) every squared volume is rational. Even assuming distinct values, the direct denominator estimate gives a lower bound of the form $\exp(-O(n\log n))$. Can we remove the logarithm and rule out ties at the same time?

## Further reading

[Non-diagonal critical central sections of the cube](https://arxiv.org/abs/2307.03792) studies how the volume varies with the normal in the unrestricted continuous problem.

[Lean statements and supporting proofs](../Slices/Separation.lean) · [Reproduce the experiments](../experiments/slices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
