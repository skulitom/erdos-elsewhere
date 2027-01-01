# How many staircases square to a full line?

**EE-232 · Counting monomial ideals**

> **In a two-variable monomial ideal, write the minimal generators as exponent pairs, starting on the y-axis and ending on the x-axis. Each step increases x by 1 or 2 and decreases y by 1 or 2. Among the 4^m step words of length m, let F(m) count those whose square is (x,y)^(2D) for some integer D. Is F(m) ≥ 4^m / 2^(C√m) for an absolute C and every sufficiently large m?**

## An excursion can disappear

Use the digits $0,1,2,3$ for the four possible (rise in $x$, drop in $y$) pairs $(1,1),(1,2),(2,1),(2,2)$ in that order. To multiply, add exponent pairs and discard repetitions and every point dominated coordinatewise by a smaller one.

The two endpoints force the width and height both to equal $D$. No generator can have total degree below $D$, since squaring it would produce a monomial of degree below $2D$. Let $A$ consist of the horizontal coordinates on the degree line itself. Exactly the condition $A+A=\{0,\ldots,2D\}$ remains. For $002100$, the point $(4,4)$ lies above degree seven, yet $A=\{0,1,2,5,6,7\}$ works.

## The cost of visiting the line

Begin and end with $0$, and fill the interior arbitrarily with $0$ and $3$. Since successive gaps in $A$ are at most two, $A$ and $A+1$ cover the first half. Using $D-1$ and $D$ covers the second. This gives $2^{m-2}$ words.

The trivial pair count forces at least order $\sqrt m$ visits to the line. Can one arrange enough visits to fill every sum while losing only order $\sqrt m$ bits of choice? Lean uses an integer loss $k$ with $k^2\le C'm$, absorbing rounding into the constant.

## Further reading

[Monomial ideals with tiny squares](https://arxiv.org/abs/1801.07672) shows how small squares can be for unrestricted generators in two variables.

[Lean statements and supporting proofs](../Stairs/Roots.lean) · [Reproduce the experiments](../experiments/stairs.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
