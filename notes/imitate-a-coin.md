# Imitate a coin

**EE-048 · Uniform approximation**

> **Toss a coin with unknown heads probability x independently n times. You see only the number of heads and must output zero or one by a deterministic rule. Let e(n) be the smallest possible maximum, over 0 ≤ x ≤ 1, of the absolute difference between x and the probability of output one. Does 8π n e(n)³ tend to 1?**

## The first accepted count

For a set $A$ of accepted counts let $P_A(x)=\Pr\{\operatorname{Bin}(n,x)\in A\}$. A rule of small error excludes 0 and includes $n$. Write $k=\min A$. Pass to a subsequence on which $k/n^{2/3}$ tends to $c$ in the extended nonnegative reals.

First suppose $0<c<\infty$. At $x=(c-\eta)n^{-1/3}$, for any fixed $0<\eta<c$, the mean lies below $k$ by order $n^{2/3}$. Chebyshev gives probability $O(n^{-2/3})$ of reaching $k$. The scaled error $n^{1/3}e(n)$ of optimal rules must therefore have lower limit at least $c$ after letting $\eta$ decrease to zero.

At $x=k/n$, the mass of count $k$ alone is asymptotic to $(2\pi k)^{-1/2}$ by Stirling's formula. Hence the same lower limit is at least

$$ \max\{c,\ (2\pi c)^{-1/2}-c\}. $$

If $c=0$ the mass estimate diverges after scaling, with bounded positive $k$ handled directly. If $c=\infty$ the first argument works with any fixed positive multiple of $n^{-1/3}$. Minimizing the displayed maximum gives $c^3=1/(8\pi)$.

## Getting the order of magnitude

Take $\delta=n^{-1/3}$. Start with coefficients $j/n$, whose Bernstein average is exactly $x$. Set the coefficients below $\delta$ to zero and those above $1-\delta$ to one. This costs at most $\delta$ in the average.

Round the cumulative sums down and use their successive differences as bits. Their partial rounding errors have absolute value below one. Summation by parts against the unimodal binomial masses bounds the extra error by twice the largest mass. For $\delta/2\le x\le1-\delta/2$ this is $O((n\delta)^{-1/2})$ by the binomial mode estimate. Outside that range, all coefficients in the nearer end region are unchanged by rounding. Chebyshev bounds the probability of escaping that region by $O(1/(n\delta))$.

## A check at two tosses

Accepting only two heads gives $x^2$. At $x=1/2$ any endpoint-correct rule gives either $1/4$ or $3/4$. Thus $e(2)=1/4$. Lean checks the quadratic example and the nonnegativity of the scaled error. The script uses exact rational samples for larger $n$. Its grid minima are lower bounds for the continuous problem.

## Further reading

[Approximation with one-bit polynomials in Bernstein form](https://arxiv.org/abs/2112.09183) studies a related approximation class after rescaling the coefficients to signs. This question singles out the identity and includes both endpoints.

[Lean statements and supporting proofs](../Curves/Imitation.lean) · [Reproduce the experiments](../experiments/curves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
