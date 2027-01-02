# The first missing angle

**EE-451 · Lee–Yang zeros**

> **Arrange k strong and n−k weak edges around n binary spins on a ring. Give a spin assignment weight W by multiplying 4 for equal neighbors on strong edges, 2 for equal neighbors on weak edges and 1 otherwise. Let J count ones. For 2 ≤ k ≤ n−2 let θ be the least positive zero of ∑ W cos((J−n/2)θ). Is θ smallest for one strong block and largest for the layout whose strong edges occur at the jumps of floor(ik/n), i = 0,…,n?**

## A real root test

Set $Z(z)=\sum Wz^J$. Each configuration pairs with its spin complement, so $Z(e^{i\theta})e^{-in\theta/2}$ is real. Its real part is precisely the cosine sum in the question. We look along the circle starting from the positive real axis.

## Two six-site polynomials

For the [six-site examples](spin-spread.md), letting $x=\cos\theta$, division of the block cosine sum by two gives

$$512\cos(3\theta)+448\cos(2\theta)+496x+245.$$

For the alternating word the coefficients in this expression become 512, 384, 552, 253. The script scans for the first sign change and bisects it. Such a numerical scan could miss a close pair or a tangency. The formal question quantifies over all earlier angles.

## Further reading

[Aperiodic Ising Models](https://arxiv.org/abs/cond-mat/9604116) discusses the role of coupling sequences in one-dimensional models.

[Lee-Yang zeros for substitutional systems](https://arxiv.org/abs/cond-mat/9902052) studies zeros of partition functions for structured couplings.

[Lean statements and supporting proofs](../Spins/Zeros.lean) · [Reproduce the experiments](../experiments/spins.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
