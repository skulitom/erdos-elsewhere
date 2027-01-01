# The thickest integer cut

**EE-317 · Convex geometry**

> **In [−1/2,1/2]^n consider normals with n distinct integer coordinates in 1,…,2n. For every n ≥ 5, does the normal (n+1,n+2,…,2n) maximize the (n−1)-dimensional volume of the hyperplane section through the origin?**

## Two ways to be wide

In three dimensions $(1,5,6)$ beats $(4,5,6)$. In four, $(1,2,7,8)$ beats $(5,6,7,8)$. A pair of large nearly equal coefficients can profit from generating a thick central slice in two coordinates. At dimension five the all-large block pulls ahead of that paired competitor.

| Dimension | Two large, rest smallest | Largest block |
|---|---:|---:|
| 3 | 1.312335 | 1.297963 |
| 4 | 1.325518 | 1.321708 |
| 5 | 1.323290 | 1.333708 |

## Comparing volumes exactly

For a normal $a$ write $s=\sum_i a_i$, $r=n-1$ and $a(J)=\sum_{j\in J}a_j$. At level $a\cdot x=t/2$ the section volume is

$$V_a(t)=\frac{\|a\|_2}{2^r r!\prod_i a_i}
\sum_{J\subseteq[n]}(-1)^{|J|}(s-t-2a(J))_+^r.$$

Indeed, reflecting each cube coordinate about $1/4$ sends $x_i$ to $1/2-x_i$ in $[0,1]$. Rescale it by $2a_i$, use inclusion-exclusion on the truncated simplex and differentiate with respect to the level. The normal length converts density into section volume. Lean compares the squares by clearing positive denominators.

For the opposite extremum see [EE-318](thin-cube.md).

## Further reading

[Non-diagonal critical central sections of the cube](https://arxiv.org/abs/2307.03792) studies how the volume varies with the normal in the unrestricted continuous problem.

[Lean statements and supporting proofs](../Slices/Wide.lean) · [Reproduce the experiments](../experiments/slices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
