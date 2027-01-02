# Branches at every level

**EE-431 · Metric trees**

> **For a tree with unit edges and path distance d, let p be the supremum of q in [1,2] for which ∑ᵢⱼ xᵢxⱼ d(i,j)^q ≤ 0 for all real vertex weights of sum zero. In the complete binary tree of height h with 2ʰ leaves, is the limit of 2ʰ(p−1)/h equal to 2?**

## Compressing the tree

Use weights expressed in the basis of child-minus-parent differences. On the edges leading to depth $i$, take the same coefficient divided by $\sqrt{2^i}$. With $f_q$ the [central second difference divided by two](power-tripod.md), the matrix of $-1/2$ times the original form on this subspace has entries

$$
2^{(i+j)/2}\left(2^{-r} f_q(|i-j|)-
\sum_{\ell=0}^{r-1}2^{-\ell-1} f_q(i+j-2\ell-1)\right),
\qquad r=\min(i,j).
$$

The leading term comes from two edges on a single branch. Otherwise the paths agree for $\ell$ steps and then separate.

## Near the leaves

Most of the roughly $2^{h+1}$ edges lie near depth $h$. Two typical edges diverge near the root. For $q=1+\delta$ their interaction is approximately $-\delta/(4h)$. Accumulating these terms suggests a threshold at $\delta\approx2h/2^h$. The compressed calculation tests this picture. A proof must also control directions that break the symmetry.

## Further reading

[On the supremal p-negative type of a finite metric space](https://arxiv.org/abs/1108.0451) gives spectral criteria for critical powers of finite spaces.

[Enhanced negative type for finite metric trees](https://arxiv.org/abs/0705.0411) studies the strict inequality at power one for trees.

[Metric trees of generalized roundness one](https://arxiv.org/abs/1008.3418) provides background on branching and generalized roundness.

[Lean statements and supporting proofs](../Powers/Binary.lean) · [Reproduce the experiments](../experiments/powers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
