# Two copies of the same lottery

**EE-468 · Mechanism design**

> **A buyer values two items additively, with independent draws from the same nonempty finite list of nonnegative integers, sampled uniformly with repetition. Sell either item at p and both for p+q, where p ≥ q ≥ 0 are integers. The buyer maximizes surplus, breaking ties toward the larger payment. Is expected revenue always at most 2 − 3/(3 + ln 2) times the better of an optimal common unit price and an optimal bundle-only price?**

## Why this constant?

In units of the single-item price, try a value that is positive with probability $a$. Conditional on being positive let $X$ have tail $1/(2x)$ on $[1/2,1]$ with the remaining atom at one. For independent positive draws,

$$\Pr(X+Y\ge 3/2)=1/2+\int_{1/2}^1\frac{dx}{4x^2(3/2-x)}
=2/3+2\ln(2)/9.$$

With $a=3/(3+\ln 2)$ the expected revenue at bundle price $3/2$ is $a$, matching optimal separate sales. A menu also charging one per single item gains $a(1-a)$ from pairs consisting of one zero and one unit value. This gives the candidate ratio $2-a$.

## Why smaller constants fail

A bundle price $0<s\le 1$ earns at most $s a^2+a(1-a)\le a$ by separating pairs with one zero from those with two positive draws. For $1<s\le 2$ it sells only to two positive draws. Conditioning on the first positive value and integrating the tail of the second gives

$s\Pr(X+Y\ge s)=\begin{cases}
1+\dfrac{\ln(2s-1)}{2s}, &1<s\le 3/2,\\[5pt]
\dfrac{1}{2(s-1)}-\dfrac{\ln(s-1)}{2s},&3/2<s\le 2.
\end{cases}$

For the first line integrate over $1/2\le x\le s-1/2$ and add the automatic successes above that interval. For the second integrate over $s-1\le x<1$ and add the atom at one. The first expression increases since $2s/(2s-1)>\ln(2s-1)$, while the second decreases. Thus even the best bundle cannot beat $a$.

Round positive values down to multiples of $1/m$ for even $m$. This cannot increase either simple benchmark. The menu's revenue converges to the stated continuous value because the positive sum has no atom at $3/2$, the atom at one stays put and positive values stay at least $1/2$. Approximating the zero mass by rationals changes every relevant expected payment by a uniformly vanishing amount, since prices above two never earn anything. Clear denominators of the masses and multiply prices and values by $m$ to get finite lists. This proves sharpness **from below** on paper. The proposed universal upper bound is the Lean target.

## Back to finite lists

The script uses an even integer scale $m$ and conditional tails $m/(2j)$ at $m/2\le j\le m$. It chooses the rational positive mass to balance the two specified benchmarks, then scans every simple price. Rational weights represent lists by clearing denominators. The question asks for an upper bound on *arbitrary* lists.

## Further reading

[Optimal Deterministic Mechanisms for an Additive Buyer](https://arxiv.org/abs/1804.06867) studies symmetry and submodularity in the two-item setting with independent valuations.

[Approximate Revenue Maximization with Multiple Items](https://arxiv.org/abs/1204.1846) provides context for comparing benchmark revenues.

[Lean statements and supporting proofs](../Bundles/Twins.lean) · [Reproduce the experiments](../experiments/bundles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
