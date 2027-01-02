# Which edge order spreads the magnetization?

**EE-449 · Statistical mechanics**

> **Arrange k strong and n−k weak edges around n binary spins on a ring. Give a spin assignment weight W by multiplying 4 for equal neighbors on strong edges, 2 for equal neighbors on weak edges and 1 otherwise. Let J count ones. For 2 ≤ k ≤ n−2 and every integer 0 ≤ t ≤ n, is ∑ W max(t−J,0) minimized by spacing strong edges at the jumps of floor(ik/n), i = 0,…,n, and maximized by putting them in one block?**

## What stays fixed?

Each edge of strength $b$ has a two by two transfer matrix with diagonal $b$ and off-diagonal 1. At zero field all these matrices share an eigenbasis. For fixed edge counts the total mass is therefore $5^k3^{n-k}+3^k$. Spin reversal fixes the mean of $J$ at $n/2$.

## One extra summation

On six sites, here are the coefficients in increasing order of $J$. A 1 labels a strong bond.

```text
101010   512  384  552  506  552  384  512
110100   512  416  496  554  496  416  512
111000   512  448  496  490  496  448  512
```

At $J\le2$ the first row has more mass than the second. For the ramp $\max(3-J,0)$ the weighted sums are 2856, 2864 and 2928 in the desired order. The question tests every such ramp.

## Further reading

[Aperiodic Ising Models](https://arxiv.org/abs/cond-mat/9604116) discusses the role of coupling sequences in one-dimensional models.

[Lee-Yang zeros for substitutional systems](https://arxiv.org/abs/cond-mat/9902052) studies zeros of partition functions for structured couplings.

[Lean statements and supporting proofs](../Spins/Spread.lean) · [Reproduce the experiments](../experiments/spins.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
