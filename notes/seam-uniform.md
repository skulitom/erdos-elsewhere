# One square watches the others go by

**EE-519 · Permutation rigidity**

> **Let v permute the labels 0,…,n−1, where n ≥ 3. Suppose that, for every t modulo n, i ↦ v(i)+t modulo n has one fixed point and a single cycle on the other n−1 labels. Must n be prime and v(i) = ai+b modulo n for some integers a,b?**

## Seven squares

Take $v(i)=3i$ modulo seven. At shift zero the nonzero labels go

$$1\to3\to2\to6\to4\to5\to1.$$

At any other shift subtract the new fixed label from every label. This returns us to the same multiplication table. With $v(i)=2i$ instead there is still one fixed label per shift but the rest form two triangles.

## Two permutations hiding in one

The list $i-v(i)$ must run through the residues exactly once, since it lists the shifts that fix each label. Its sum is zero modulo $n$. For even $n$ the sum of the residues is instead $n/2$ modulo $n$.

For $n>3$ the list $i+v(i)$ must also have distinct entries. If $i+v(i)=j+v(j)$ modulo $n$ at different indices, the shift $t=j-v(i)$ exchanges them. A two-cycle is then too short.

Subtracting $v(0)$ from the outputs only reorders the shifts. After that normalization, the search assigns outputs one at a time. Whenever adding an arrow closes a cycle in any shifted partial permutation, that cycle is permanent. Its length must be one or $n-1$. The pruning uses no assumption about the form of the answer.

## Further reading

[On the monodromy and spin parity of single-cylinder origamis in the minimal stratum](https://arxiv.org/abs/2502.09498) studies the permutation description of square-tiled surfaces. Here the cycle type is prescribed after every horizontal shift.

[Lean statements and supporting proofs](../Seams/Uniform.lean) · [Reproduce the experiments](../experiments/seams.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
