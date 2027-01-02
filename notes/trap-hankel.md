# Are all the gap matrices positive definite?

**EE-585 · Moment problems in mathematical physics**

> **At n strictly increasing positions on a line, suppose each coordinate xᵢ equals the sum over j ≠ i of (xᵢ−xⱼ)/|xᵢ−xⱼ|³. Write gᵢ = xᵢ₊₁−xᵢ with indices starting at zero. For all integers k ≥ 1 and r ≥ 0 with r+2k ≤ n, is the matrix with entries gᵣ₊ᵢ₊ⱼ for 0 ≤ i,j < k positive definite?**

## Gaps as moments

For four particles the gaps are approximately $0.982423,0.908759,0.982423$. For five they are $0.920803,0.822101,0.822101,0.920803$. The first interesting determinant is $g_i g_{i+2}-g_{i+1}^2$. The full question asks for positivity against **every** polynomial coefficient vector of the allowed length.

It suffices to test the largest matrices starting at offsets zero and one. Moving the start two places is equivalent to removing the first row and column. Shorter matrices are principal submatrices.

## Certifying tiny determinants

The equations minimize the strictly convex energy

$$\frac12\sum_i x_i^2+\sum_{i<j}\frac1{x_j-x_i}$$

on the ordered chamber. It blows up on collisions and at infinity. For a proposed ordered vector $y$, let $F(y)$ be the vector of left sides minus right sides. Then

$$\max_i |y_i-x_i|\le\max_i|F_i(y)|.$$

At the largest positive displacement every pairwise repulsion acting there has decreased or stayed fixed. The most negative displacement gives the reverse inequality.

The script encloses residuals by integer division. If each coordinate is within $e$, each gap is within $2e$. Subtract $2ke$ from the diagonal of the proposed size-$k$ matrix before checking its leading principal minors by fraction-free elimination. The subtraction dominates the error in any unit-vector quadratic form.

## Further reading

[Minimum energy state of the one-dimensional Coulomb chain](https://journals.aps.org/pre/abstract/10.1103/PhysRevE.55.4017) develops a density approximation for an inhomogeneous trapped chain.

[Lean statements and supporting proofs](../Trap/Hankel.lean) · [Reproduce the experiments](../experiments/trap.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
