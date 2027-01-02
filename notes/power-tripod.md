# Three long arms

**EE-429 · Metric geometry**

> **For a tree with unit edges and path distance d, let p be the supremum of q in [1,2] for which ∑ᵢⱼ xᵢxⱼ d(i,j)^q ≤ 0 for all real vertex weights of sum zero. Join three paths of m edges at one endpoint and write pₘ for this number. Does (log m)²(pₘ−4/3) tend to π³/√3, with natural logarithms?**

## One matrix instead of three arms

Put $f_q(k)=((k+1)^q+|k-1|^q-2k^q)/2$. Use edge differences as a basis of zero-sum vertex weights and multiply the resulting form by $-1/2$. On one ray the entries become $f_q(|i-j|)$. Between rays they are $-f_q(i+j-1)$ for depths starting at one. The symmetric block is therefore the difference of the first matrix and twice the second **unsigned** matrix.

With just one step, assign weight 1 to each leaf and $-3$ to the center. The original form is $6\cdot2^q-18$.

## Guessing a very slow scale

For large separation the second difference resembles a multiple of $k^{q-2}$. Replace the matrices by kernels $|x-y|^{q-2}$ and $(x+y)^{q-2}$. On a logarithmic coordinate the formal ratio of their Fourier multipliers (second over first) is

$$ \frac{\sin(\pi(q-1)/2)}{\cosh(\pi\xi)}. $$

Equating twice this expression to one at frequency zero predicts $4/3$. Treat the first effective frequency as $\pi/\log m$ and expand to get the proposed correction. The frequency and boundary effects are heuristic. Even the observed scaled corrections at 16 and 64 are only 1.08 and 1.89.

## Further reading

[On the supremal p-negative type of a finite metric space](https://arxiv.org/abs/1108.0451) gives spectral criteria for critical powers of finite spaces.

[Enhanced negative type for finite metric trees](https://arxiv.org/abs/0705.0411) studies the strict inequality at power one for trees.

[Lean statements and supporting proofs](../Powers/Tripod.lean) · [Reproduce the experiments](../experiments/powers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
