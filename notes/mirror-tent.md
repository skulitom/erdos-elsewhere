# One high point under both inequalities

**EE-238 · Stability of functional inequalities**

> **On the integers 0 through N, take real values f with both endpoints zero. Require 2f(i) ≤ 2 + f(i−d) + f(i+d) whenever d is a power of two and both neighbors exist. For N = 2^r and any prescribed t, can a nonnegative function satisfying the same test for both signs attain at t the largest value possible under the original one-sided tests?**

## A failure at the center

In quarter units, the bisection envelope from [EE-237](tent-crown.md) reaches $9$ at both neighbors of the center, which has height $4$. Its downward defect is $(9+9-8)/4=5/2$, too large. But the profile

$$\tfrac14(0,\ 7,\ 6,\ 9,\ 4,\ 3,\ 0,\ 0,\ 0)$$

still attains the same height at three. It passes every test in both directions. Reflecting this witness attains the other peak.

## How to shorten a certificate

Cover only odd targets in the left half. Reflection handles the right half. For even targets, double the horizontal scale of a witness from the preceding grid and fill the new positions by linear interpolation. At even radii, tests at the inserted points are averages of old tests. At radius one the defect is zero at a new position and half the old radius-one defect at an old position. The experiment checks the resulting profiles directly against all inequalities.

## Further reading

[A general theory of almost convex functions](https://arxiv.org/abs/math/0101262) places restricted convex combinations in a wider setting.

[Lean statements and supporting proofs](../Tents/Mirror.lean) · [Reproduce the experiments](../experiments/tents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
