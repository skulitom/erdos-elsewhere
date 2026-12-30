# ABBA and BAAB

**EE-026 · Pattern counts**

Arrange $n$ A’s and $n$ B’s in a line, with $n\ge3$. Count ways to read ABBA from four increasing positions. Count BAAB the same way. Score the **smaller** count. Letters may be skipped.

> **Does some four-block word $A^{n-j}B^jA^jB^{n-j}$ always attain the highest score? Must every winner have this form after possibly exchanging A and B?**

The two counts agree in this family. For ABBA, choose one A from each A block and two B’s from the first B block. Thus the proposed maximum is

$$
\max_{1\le j<n} (n-j)j\binom{j}{2}.
$$

For example, `AABBBBBBAAAAAABB` scores 180 in each direction. A word optimized for just one pattern can score zero in this contest.

## The small winners

[Exhaustive enumeration](../words_checks.py) fixes the first letter A and tries all locations for the remaining A’s. Each column has just one winner under that convention.

| $n$ | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $j$ | 2 | 3 | 4 | 5 | 5 | 6 | 7 | 8 | 8 | 9 |
| Score | 2 | 9 | 24 | 50 | 100 | 180 | 294 | 448 | 672 | 972 |

The calculation uses the numbers of B’s before each A. For a pair of A’s with counts $q_i,q_j$, $i<j$, there are $\binom{q_j-q_i}{2}$ ways to put the B’s between them, and $q_i(n-q_j)$ ways to put the B’s outside them. The script sums these formulas using first and second moments, with a separate subsequence counter as a check through $n=7$.

## A continuous upper bound

Here is an argument for the leading term $27n^4/512$ and a tighter bound at finite $n$. The gap that remains is an integer rounding problem.

Choose one A uniformly and let $X$ be the fraction of B’s before it. Choose one B uniformly and let $Y$ be the fraction of A’s after it. Write

$$
m=\mathbb E X=\mathbb E Y,\qquad a=\mathbb E X^2,\qquad b=\mathbb E Y^2.
$$

The means agree by counting BA pairs. Reversing the whole word preserves both pattern counts and sends $m$ to $1-m$, so assume $m\ge1/2$. For an independent copy $X'$ we have $b=\mathbb E\min(X,X')$. Indeed both sides ask for the chance that a random B precedes two independently sampled A’s. Likewise $a=\mathbb E\min(Y,Y')$.

The pair formulas above now give, with $P,Q$ counting ABBA and BAAB,

$$
\frac{2P}{n^4}=a-m^2-\frac{m-b}{n},\qquad
\frac{2Q}{n^4}=b-m^2-\frac{m-a}{n}.
$$

For the first formula use $\mathbb E(X-X')^2=2(a-m^2)$ and $\mathbb E|X-X'|=2(m-b)$. The second follows by counting between two B’s.

### A moment inequality

We claim **$ab\le m^3$** when $m\ge1/2$. Allow any finitely supported $X$ in $[0,1]$, keeping $m,a$ fixed and writing $b=\mathbb E\min(X,X')$.

1. The quantity $b$ is convex in the probability masses, since it equals $\int_0^1\Pr(X>t)^2\,dt$. With at least four support points, vary the masses along a nonzero direction preserving total mass, mean and second moment. At one endpoint of the allowed interval $b$ does not decrease and a mass vanishes. Repeat until at most three points remain.
2. For three points, keep the two outer locations fixed and rescale their interval to $[0,1]$. Write $U$ for the rescaled variable, $y$ for the middle location, $u=\mathbb E U$ and $D=u-\mathbb E U^2$. The masses at $0,y,1$ are respectively

$$
1-u-D/y,\qquad \frac{D}{y(1-y)},\qquad u-D/(1-y).
$$

Then $\mathbb E\min(U,U')=u^2+D^2/(y(1-y))$. This is largest at an endpoint of the feasible interval $[D/(1-u),1-D/u]$, since $y(1-y)$ is concave. There a mass vanishes. Undoing the rescaling preserves the comparison and the two specified moments.

3. For two points $m-L,m+R$, the variance is $LR$ and $b=m-LR/(L+R)$. Both $L$ and $R$ are at most $m$ because $R\le1-m$. Expanding $(m-L)(m-R)\ge0$ gives $m(L+R)\le a$. Substitution yields $ab\le m^3$. A constant variable gives equality directly.

### Back to the word

Relabel $a,b$ so that $a\le b$. Put $t=\sqrt m$. Then $a\le t^3$ and $na\ge nm^2\ge t^3$. Expanding $(t^3-a)(na-t^3)\ge0$ and using $ab\le t^6$ gives $na+b\le(n+1)t^3$. Consequently

$$
\frac{2\min(P,Q)}{n^4}
\le (1-t)t^2(t-1/n).
$$

The right side is precisely the proposed expression after normalization, with the **real** choice $j=nt$. Dropping the $1/n$ correction gives at most $27/256$, attained in the limiting expression at $t=3/4$. Taking $j$ nearest to $3n/4$ in the construction matches the leading term.

The continuous estimate does not identify the best integral word. A way forward would be to quantify how much a third support point costs when $nt$ lies between integers.

## What is checked

[Lean](../Words/Nest.lean) proves the four-block formula, letter-exchange symmetry, the two-point inequality and the last algebraic bounds. The support reduction and the passage from words to moments are arguments on this page. The targets are `sharp` and `unique`.

For related questions on the distribution of a single pattern count see Menon and Singh, [Subsequence frequency in binary words](https://arxiv.org/abs/2306.07870).

This AI-assisted proposal and its arguments have not undergone independent mathematical review. Novelty and open status remain unverified.

[Back to the collection](../README.md)
