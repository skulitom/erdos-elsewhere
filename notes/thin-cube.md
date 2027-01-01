# A single gap for the thinnest cut

**EE-318 · Asymptotic convex geometry**

> **In [−1/2,1/2]^n consider normals with n distinct integer coordinates in 1,…,2n. For n ≥ 2, is some minimum-volume central hyperplane section attained by taking the k largest available coordinates and the n−k smallest, for some 1 ≤ k ≤ n?**

## A misleading run of small cases

For $n=5$ take $a=(1,2,3,4,10)$. The last coordinate is fixed by the first four and never leaves the cube, since $1+2+3+4=10$. The section is a graph over an entire unit four-cube. Its squared volume is $\|a\|_2^2/10^2=13/10$.

For $n>5$ even the smallest $n-1$ coordinates sum to more than $2n$. The same formula need no longer hold. The [exact slice formula](wide-cube.md) still works.

## Two different searches

For $2\le n\le10$ the experiment tries all $\binom{2n}{n}$ choices. For larger $n$ it only compares the $n$ proposed splits. The latter calculation multiplies the polynomials $1-z^{a_i}$ and collects equal subset sums before applying the truncated powers.

| Dimensions tested | Winning number of large coordinates within this family |
|---|---:|
| 2–27 | 1 |
| 28–37 | 2 |
| 38–44 | 3 |

Thus fixing one large coordinate would give a false generalization even before considering normals with several gaps.

## Further reading

[Non-diagonal critical central sections of the cube](https://arxiv.org/abs/2307.03792) studies how the volume varies with the normal in the unrestricted continuous problem.

[Lean statements and supporting proofs](../Slices/Thin.lean) · [Reproduce the experiments](../experiments/slices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
