# Climbing toward the triangular numbers

**EE-588 · Spectral theory**

> **For n strictly increasing real coordinates satisfying xᵢ = ∑ⱼ≠ᵢ (xᵢ−xⱼ)/|xᵢ−xⱼ|³, form the operator (Hu)ᵢ = uᵢ + 2∑ⱼ≠ᵢ (uᵢ−uⱼ)/|xᵢ−xⱼ|³. Order its eigenvalues λ(n,k) increasingly with multiplicity, starting at k = 1. For all 3 ≤ k ≤ n do we have λ(n,k) < λ(n+1,k) < k(k+1)/2?**

## Frequencies squared

The operator is the Hessian of the [trap energy](trap-hankel.md). A constant displacement has eigenvalue 1. Substituting the equilibrium coordinates themselves gives eigenvalue 3. For three particles write the positions as $(-a,0,a)$ with $a^3=5/4$. The vector $(1,-2,1)$ then gives $1+6/a^3=29/5$.

The third eigenvalue rises from $5.8$ to about $5.80994$ at four particles, and to about $5.87698$ at 35. Its proposed ceiling is six. Adding a particle moves all earlier sites, so ordinary interlacing for principal submatrices does not apply directly.

## Checking every mode

The program proposes eigenpairs by floating-point plane rotations. Then it rounds the vectors and eigenvalues to rationals, encloses every interaction weight using the equilibrium error bound and computes an integer upper bound on the squared residual.

For a real symmetric matrix and nonzero $u$, some eigenvalue lies within $\lVert Hu-\lambda u\rVert/\lVert u\rVert$ of $\lambda$, by expansion in an orthonormal eigenbasis. Finding $n$ disjoint intervals proves they account for all $n$ eigenvalues. The comparison uses the interval endpoints.

## Further reading

[Eigenmodes and thermodynamics of a Coulomb chain in a harmonic potential](https://arxiv.org/abs/cond-mat/0402462) analyzes long-wavelength modes in the continuum limit. The question asks for strict finite-size comparisons.

[Lean statements and supporting proofs](../Trap/Modes.lean) · [Reproduce the experiments](../experiments/trap.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
