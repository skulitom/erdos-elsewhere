# Is the largest discrepancy always at zero?

**EE-573 · Approximation theory**

> **For n ≥ 4, let Bₙ be minus the smallest coefficient of (1−2x)⁴ in the degree n basis binom(n,i)xⁱ(1−x)ⁿ⁻ⁱ. Set Tₙ = (6n + 18 − n³Bₙ)/12. For N ≥ 4 let H(z) count n from 4 through N with Tₙ ≤ z². Is |H(z) − (N−3)z| ≤ H(0) for every real 0 ≤ z ≤ 1?**

## The coefficient that needs the biggest lift

To make every coefficient nonnegative one can add the same constant $B_n$ to the polynomial. Write $t=n-2i$. Multiplying the coefficient at $i$ by $n(n-1)(n-2)(n-3)$ gives

$$(t^2-3n+4)^2 - 6n^2 + 18n -16.$$

The whole search reduces to the two allowed squares bracketing $3n-4$. At $n=7$ and $8$ the required lift is the same, $1/7$. Yet $T_7=11/12$ and $T_8<0$.

## A distribution from rounding

The nearest $t$ has to match the parity of $n$. If its signed error from $\sqrt{3n-4}$ is $u$, then $T_n=u^2+O(n^{-1/2})$ for the minimizing choice. A uniform rounding error in $[-1,1]$ would give the comparison line in the question.

The proposed inequality is sharp by construction at zero. For example at $N=100$, 30 of the 97 indices are already counted there. To test a whole continuous interval, sort the clipped $T_n$ and check both sides of each jump, squaring only nonnegative quantities. Repeated jumps can be split into individual steps without increasing the maximum.

## Further reading

[Bernstein Polynomial](https://mathworld.wolfram.com/BernsteinPolynomial.html) describes the basis and its degree recurrence.

[Lean statements and supporting proofs](../Bernstein/Quartic.lean) · [Reproduce the experiments](../experiments/bernstein.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
