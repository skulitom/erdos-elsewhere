# How large a gap can hide?

**EE-107 · Discrete geometry**

> **Two rulers each have n ≥ 2 distinct integer marks, starting at zero, and the same multiset of pairwise distances. Let G and H be their respective largest gaps between consecutive marks. Is G ≤ C√n H for some universal constant C?**

## Add, then subtract

Let $U=\{0,1,\ldots,k,2k\}$, $p=2k+1$ and $q=p+1$. Use the two rulers

$$ A=\{pa+qb:a,b\in U\},\qquad B=\{pa+q(2k-b):a,b\in U\}. $$

Each has $(k+2)^2$ distinct marks. Indeed an equality of two sums implies that the two $b$ entries agree modulo $p$ and hence agree. The same works after the reflection. The multiset of signed differences of $A$ is unchanged for $B$, by swapping the two $b$ indices in each ordered pair. Keep only the positive differences.

## A large jump on the right

On $A$, the last point comes from $a=b=2k$. Reducing either index costs at least $kp$, and reducing $a$ by $k$ attains that cost. Thus $G\ge kp$.

Translate $B$ by $-2kq$. It now consists of $p(a-b)-b$. Every integer $j$ from $-2k$ to $2k$ occurs as $a-b$. Each such group is contained in $[pj-2k,pj]$. Consecutive groups are ordered, nonempty, and even the greatest possible gap between them is at most $p+2k$. So

$$ \frac GH\ge\frac{k(2k+1)}{4k+1}>\frac k2. $$

The trivial upper bound uses the fact that the largest reading is the span. The question is whether the remaining readings force a better comparison. Lean squares the proposed inequality to avoid a square root.

## Further reading

[The Structure of Homometric Sets](https://epubs.siam.org/doi/10.1137/0603035) studies sets with equal multisets of differences.

[Lean statements and supporting proofs](../Echoes/Gap.lean) · [Reproduce the experiments](../experiments/echoes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
