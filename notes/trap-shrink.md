# Which gap loses the largest fraction?

**EE-586 · Comparison principles**

> **At n strictly increasing positions on a line, suppose each coordinate xᵢ equals the sum over j ≠ i of (xᵢ−xⱼ)/|xᵢ−xⱼ|³. Write gᵢ = xᵢ₊₁−xᵢ with indices starting at zero. Compare the chain of n ≥ 2 particles with the equilibrium for n+1. If hᵢ are the new gaps, is h₀/g₀ < 1 with hᵢ/gᵢ strictly decreasing for 0 ≤ i ≤ n−2?**

## Which end do we count from?

From four to five particles the old gaps are about $0.982423,0.908759,0.982423$. Starting from the left, divide the first three new gaps by these. The ratios are about $0.9373,0.9046,0.8368$.

The physical trap is symmetric. The asymmetry comes from matching by index and leaving the **rightmost** new gap unmatched. Reflection gives a corresponding rule if we begin at the other end.

## A stronger comparison

Write $y$ for the new coordinates. The signed change of a gap is the first difference of $y_i-x_i$. Ordering the ratios asks for strict concavity of the piecewise linear map taking old sites to their matched new sites, in the sense of strictly decreasing successive slopes.

For two particles the cubed gap is 2. For three it is $5/4$. For larger chains the experiment uses [residual bounds](trap-hankel.md) and checks the cross-products with the rounded quantities moved against the inequality.

## Further reading

[Minimum energy state of the one-dimensional Coulomb chain](https://journals.aps.org/pre/abstract/10.1103/PhysRevE.55.4017) develops a density approximation for an inhomogeneous trapped chain.

[Lean statements and supporting proofs](../Trap/Shrink.lean) · [Reproduce the experiments](../experiments/trap.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
