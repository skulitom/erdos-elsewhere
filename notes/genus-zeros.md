# Real zeros after banning short pairs?

**EE-268 · Genus polynomials**

> **Match the 2n labeled sides of a polygon in pairs, gluing paired sides in opposite directions to form an orientable surface. A pair's span is the smaller cyclic distance between its two labels. For n ≥ 3 let Pₙ(x) be the sum of x raised to the genus over all matchings with every span at least three. Does Pₙ split into linear factors over the reals for every n?**

## The first rows

A noncrossing diagram has an adjacent pair, so the constant term vanishes. After dividing by $x$, the polynomials at $n=6,7,8$ are

$$
\begin{aligned}
29 &+ 537x + 271x^2,\\
49 &+ 3304x + 8510x^2,\\
76 &+ 14678x + 123672x^2+51077x^3.
\end{aligned}
$$

Every coefficient is nonnegative. Any real zero of the original polynomial must therefore be nonpositive. The formal statement asks for a positive constant times a product of factors $x+t$ with $t\ge0$.

## A cutoff that fails

Keep the same definition but require span at least six on eighteen labeled sides. Enumeration gives

$$x(30+972x+9689x^2+12868x^3).$$

The cubic has discriminant $-6306356099112$. This rules out an argument that would apply equally to every minimum span.

## Further reading

[The genus of a random chord diagram is asymptotically normal](https://arxiv.org/abs/1108.5214) treats the genus distribution for unrestricted matchings.

[Lean statements and supporting proofs](../Handles/Polynomial.lean) · [Reproduce the experiments](../experiments/handles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
