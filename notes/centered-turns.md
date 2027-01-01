# All but the outer two

**EE-081 · Inverse problems**

> **For m ≥ 2, take 2m+1 distinct roots on the real line, symmetric about zero, with outermost gap one at each end. Is there exactly one such root set for which the monic polynomial has a critical point at the midpoint of every gap except the two outermost?**

## Counting conditions

There are $m$ independent gaps after imposing symmetry. Fixing the outer gap leaves $m-1$ variables. The desired midpoint conditions also come in mirrored pairs, leaving $m-1$ equations. A square system can have many solutions or none.

For roots $x_0<\cdots<x_{n-1}$ the logarithmic derivative is

$$ F(t)=\frac{P'(t)}{P(t)}=\sum_{j=0}^{n-1}\frac1{t-x_j}. $$

It decreases strictly from positive infinity to negative infinity in each gap, so it has one zero there. At the midpoint the two neighboring terms cancel. A positive value puts the critical point to the right of the midpoint, a negative value to the left. Lean uses the sum directly.

## The five-root calculation

The roots are $-a-1,-a,0,a,a+1$ with $a>0$. At $-a/2$ the terms from $-a$ and 0 cancel. The remaining equation, divided by two, is

$$ \frac1{a+2}-\frac1{3a}-\frac1{3a+2}=0. $$

Clearing denominators gives $3a^2-8a-4=0$. The positive root is $(4+2\sqrt7)/3$. The other interior equation follows by reflection. Lean checks the polynomial identity and uniqueness of the positive solution of the quadratic.

## Searching at higher degrees

With outer gap one, the computed central gap is about 4.957 at $m=3$, 8.579 at $m=5$ and 17.517 at $m=10$. The experiment reports residuals as well as the gaps. Its Newton iterations start from a symmetric array, so finding a solution says little about possible branches elsewhere.

## Further reading

[Ratio vectors of polynomial-like functions](https://arxiv.org/abs/math/0509488) describes ratio vectors. This question fixes all but the first and last ratios at one half.

[Lean statements and supporting proofs](../Turning/Balance.lean) · [Reproduce the experiments](../experiments/turning.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
