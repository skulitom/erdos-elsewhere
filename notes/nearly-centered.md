# A parity test for nearly centered turns

**EE-083 · Real analysis**

> **For a fixed n ≥ 2, can one find, for every ε > 0, a degree-n polynomial with n distinct real roots whose critical point in every gap is within ε times that gap’s length of its midpoint, if and only if n is even?**

## A single tolerance for every gap

For roots $x_0<\cdots<x_{n-1}$ the logarithmic derivative is

$$ F(t)=\frac{P'(t)}{P(t)}=\sum_{j=0}^{n-1}\frac1{t-x_j}. $$

It decreases strictly from positive infinity to negative infinity in each gap, so it has one zero there. At the midpoint the two neighboring terms cancel. A positive value puts the critical point to the right of the midpoint, a negative value to the left. Lean uses the sum directly.

The bound is relative to the gap even when that gap shrinks. A quadratic has its critical point exactly halfway between the roots.

## A gap of at least one fourteenth in degree three

After reflection and scaling put the roots at $-a,0,1$ where $0<a\le1$. At $4/7$ the logarithmic derivative is at least

$$ 7/11+7/4-7/3=7/132>0. $$

Its zero in the longer gap lies beyond $4/7$, hence more than $1/14$ of a gap away from the midpoint.

## Why six works

First allow weights $2,1,1,2$ at $0,1,3/2,5/2$. The weighted logarithmic derivative vanishes at the three midpoints $1/2,5/4,2$. Lean checks all three cancellations.

Now split each double root into two simple roots a distance $h$ apart, centered at the former double root. On compact subintervals of the three old gaps the logarithmic derivatives converge to the weighted one. By the opposite signs on either side of each old midpoint, the critical points there tend to those midpoints.

Within each new tiny gap rescale distance by $h$ and multiply the logarithmic derivative by $h$. Contributions from all distant roots tend to zero. The two local terms tend to $1/u+1/(u-1)$ for normalized position $0<u<1$, giving a limiting relative position of $1/2$.

## What finite evidence can certify

For each even degree through 22 the script supplies integer gaps. It checks opposite strict signs at the two rational points one millionth of a gap to either side of every midpoint. A fixed tolerance cannot settle the quantifier over all positive tolerances.

## Further reading

[Ratio vectors of fourth degree polynomials](https://arxiv.org/abs/math/0312404) studies exact ratios at degree four. Here we ask about closure at the all-halves vector as the degree varies.

[Lean statements and supporting proofs](../Turning/Parity.lean) · [Reproduce the experiments](../experiments/turning.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
