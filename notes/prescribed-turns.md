# Write a word with turning points

**EE-080 · Real algebra**

> **For odd n ≥ 5, take n distinct integer roots in [0,n³] and form the monic polynomial with those roots. In each gap between consecutive roots, write L or R if its unique critical point lies strictly left or right of the midpoint. Can every word of length n−1 beginning with L and ending with R be realized with no ties?**

## Two forced letters

For roots $x_0<\cdots<x_{n-1}$ the logarithmic derivative is

$$ F(t)=\frac{P'(t)}{P(t)}=\sum_{j=0}^{n-1}\frac1{t-x_j}. $$

It decreases strictly from positive infinity to negative infinity in each gap, so it has one zero there. At the midpoint the two neighboring terms cancel. A positive value puts the critical point to the right of the midpoint, a negative value to the left. Lean uses the sum directly.

In the first gap all remaining terms are negative. In the last they are positive. These are the forced L and R. At degree five, roots $0,1,5,9,10$ give LRLR. The inner left midpoint is 3 and the sum there is

$$ 1/3-1/6-1/7=1/42. $$

Reflection supplies the next sign.

## Guess with real numbers, check with integers

The script starts from a symmetric list of gaps and searches for perturbations that make the interior midpoint sums have prescribed small signs. It rounds scaled gaps to integers. A separate calculation accepts a witness only if all gaps are positive, their sum is at most $n^3$, and exact integer arithmetic gives the requested word. A numerical failure to find roots would leave the instance unresolved.

The Lean target quantifies over all Boolean functions on indices. Only indices $0$ through $n-2$ are read, with true representing R. The supporting results check endpoint cancellation and the two nontrivial signs for the degree-five example.

## Further reading

[Ratio vectors of polynomial-like functions](https://arxiv.org/abs/math/0509488) studies where critical points lie as fractions of their gaps. We retain one bit of information from each fraction.

[Lean statements and supporting proofs](../Turning/Script.lean) · [Reproduce the experiments](../experiments/turning.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
