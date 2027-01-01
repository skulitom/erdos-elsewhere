# A change of shape at twelve

**EE-371 · Extremal polynomials**

> **Take the monic polynomial P whose roots are n distinct vertices of the regular 2n-gon of complex 2n-th roots of unity. Exclude the two choices that are themselves regular n-gons. Set n = 2m and let S sum |z|² over the n−1 zeros of P′ with multiplicity. For every m ≥ 6, must 2S^m ≥ m^m?**

## A change of leader

Compare two configurations on the $2n$-point grid. The first starts at the even vertices and moves the root at index 0 to index 1. The second takes every index congruent to 0 or 1 modulo four.

| $n$ | One move | Paired groups |
|---:|---:|---:|
| 8 | 3.118661 | 3.363586 |
| 10 | 4.323820 | 4.352753 |
| 12 | 5.632090 | 5.345392 |
| 14 | 7.020633 | 6.340066 |

These are numerical comparisons. At twelve roots the second value also wins a search over all 56,821 irregular configurations up to rotation and reflection. A continuation of the small-size pattern would have suggested the wrong candidate.

## Repeated critical points

The second choice has polynomial $(z^m-1)(z^m-i)$. As in the [radius question](critical-gap.md), its derivative has $m-1$ zeros at the origin and $m$ more of squared radius $r=2^{-1/m}$. Thus $S=mr$ gives equality. The question is whether any irregular arrangement can do better in the indicated range.

A list in Lean records the full critical multiset by requiring that its monic product times $n$ equals the derivative at every complex input. Merely listing the distinct critical points would give the wrong normalization.

## Further reading

[A Stability Version of the Gauss-Lucas Theorem and Applications](https://arxiv.org/abs/1805.10454) gives context on bounds for critical points in terms of the roots.

[Lean statements and supporting proofs](../Critical/Moment.lean) · [Reproduce the experiments](../experiments/critical.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
