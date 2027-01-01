# Can a histogram identify its factors?

**EE-391 · Inverse problems for Schur functions**

> **For fixed n, histogram the positive Schur coefficients of s(n−a,a) s(n−b,b) for each 0 ≤ a ≤ b ≤ n/2. Require a coefficient ≥ 2. Are the coincidences between distinct products precisely these, up to exchange? At n = 3k pair (k−1,k−1) with (k−1,k) for k ≥ 2, and (k−2,k−1) with (k−1,k+1) for k ≥ 3. At n = 3k+2 pair (k,k) with (k+1,k+1) for k ≥ 1.**

## An example where the names matter

The products $s_{(4,1)}^2$ and $s_{(3,2)}^2$ each have twelve single copies and three double copies. They disagree about which shapes repeat. Here are all the repeated shapes, with trailing zeros suppressed.

| First product | Second product |
| --- | --- |
| $(7,2,1)$ | $(5,4,1)$ |
| $(6,3,1)$ | $(5,3,2)$ |
| $(5,4,1)$ | $(4,3,2,1)$ |

## Two coincidences at nine

Use the pair of short row lengths to name a product. The histograms of $(1,2)$ and $(2,4)$ are both $(27,10)$, while $(2,2)$ and $(2,3)$ both yield $(32,15,4)$. The first coordinate always counts shapes of multiplicity one.

The formal question orders the two pairs lexicographically and compares their [threshold counts](strip-layers.md) at all positive integers. Successive differences recover the histogram. We exclude multiplicity-free products since very different choices of factors can otherwise leave just a single number.

## Further reading

[Conjugation properties of tensor product multiplicities](https://arxiv.org/abs/1405.4887) studies a related equality of lists up to permutation for SU(3) tensor products.

[Lean statements and supporting proofs](../Strips/Histograms.lean) · [Reproduce the experiments](../experiments/strips.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
