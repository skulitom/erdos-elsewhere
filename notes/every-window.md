# Every piece of a sign sequence

**EE-117 · Harmonic analysis**

> **Is there an infinite sequence of signs ±1 such that for every block of m consecutive signs, the polynomial using that block as its coefficients in increasing degree has squared magnitude at most 6m everywhere on the complex unit circle?**

## A local obstruction

Test at $1,-1,i,(3+4i)/5,(-3+4i)/5$. Negating every sign or every other sign preserves the test, because the coefficients are real and conjugation preserves magnitude. Normalize the first two signs to $+,+$.

Extend every surviving word by one sign and check only suffixes ending at that sign. With the proposed constant **replaced by three**, these are the counts.

| Length | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Words | 1 | 2 | 3 | 5 | 7 | 8 | 9 | 8 | 5 | 3 | 1 | 0 |

The experiment uses Gaussian integers, clearing denominators before comparison. It makes no approximation to the maximum between samples. A single violating point suffices to discard a word.

## A way to get cancellation

Given two polynomials $P,Q$ with $m$ coefficients, concatenate them in the two ways $P+z^mQ$ and $P-z^mQ$. The sum of squared magnitudes doubles on the circle. The new pair has length $2m$, so the average energy per coefficient stays the same.

Lean proves this local identity. A window reaching across a join can contain an arbitrary suffix on one side and an arbitrary prefix on the other. Controlling those cross terms is the challenge.

## Further reading

[Bounds on Rudin-Shapiro polynomials of arbitrary degree](https://arxiv.org/abs/1909.08777) proves a bound of ten for squared magnitude divided by window length for the Rudin–Shapiro sequence.

[Lean statements and supporting proofs](../Keys/Windows.lean) · [Reproduce the experiments](../experiments/keys.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
