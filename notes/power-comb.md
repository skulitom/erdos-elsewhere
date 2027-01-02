# A comb with unit teeth

**EE-430 · Metric embeddings**

> **For a tree with unit edges and path distance d, let p be the supremum of q in [1,2] for which ∑ᵢⱼ xᵢxⱼ d(i,j)^q ≤ 0 for all real vertex weights of sum zero. Attach one new leaf to each vertex of a path on m vertices. For the resulting comb, does (p−1) log m tend to log 2, using natural logarithms?**

## A test using only the teeth

Give every leaf weight 1 and every base vertex weight $-1$. After multiplying the form by $-1/2$, each matched pair contributes 1. Two distinct oriented teeth with bases $r$ apart give the matrix entry

$$ -\frac{(r+2)^q-2(r+1)^q+r^q}{2}. $$

For $q$ just above one, a rough row sum of the magnitudes away from the diagonal is $m^{q-1}-1$. A sign change near $m^{q-1}=2$ would explain the logarithm.

## A remaining difficulty

A test vector only obstructs large exponents. The full form also allows arbitrary weights along the base path, whose interactions with the teeth can affect the smallest eigenvalue. The experiment keeps all $2m-1$ independent differences.

## Further reading

[On the supremal p-negative type of a finite metric space](https://arxiv.org/abs/1108.0451) gives spectral criteria for critical powers of finite spaces.

[Enhanced negative type for finite metric trees](https://arxiv.org/abs/0705.0411) studies the strict inequality at power one for trees.

[Metric trees of generalized roundness one](https://arxiv.org/abs/1008.3418) studies limiting behavior on branching metric trees.

[Lean statements and supporting proofs](../Powers/Comb.lean) · [Reproduce the experiments](../experiments/powers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
