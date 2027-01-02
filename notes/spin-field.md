# One change of leader

**EE-452 · Magnetic response**

> **Arrange k strong and n−k weak edges around n binary spins on a ring. Give a spin assignment weight W by multiplying 4 for equal neighbors on strong edges, 2 for equal neighbors on weak edges and 1 otherwise. Let J count ones. At bias z > 1 compare the means of J with weights Wz^J for the single strong block and for strong edges at jumps of floor(ik/n), i = 0,…,n. When 2 ≤ k ≤ n−2, does the block lead up to a unique tie, after which the evenly spaced layout always leads?**

## The field tilts the weights

Let $P,Q$ be the [field polynomials](spin-zero.md) of the block and evenly spaced layouts. The two means are $zP'(z)/P(z)$ and $zQ'(z)/Q(z)$. Their order is the sign of

$$ H(z)=zP'(z)Q(z)-P(z)zQ'(z). $$

For four sites and two strong bonds, $H(2)=20928$ while $H(4)=-345600$. Both means still tend to four at large bias.

## Count sign changes

Symmetry makes $H(1)=0$. The experiment expands $H(1+t)$ with integer arithmetic. A positive initial nonzero coefficient, a negative last one and just one change of sign would force a unique positive root by Descartes' rule and continuity. This is a possible route to the question, stronger than sampling fields.

## Further reading

[Aperiodic Ising Models](https://arxiv.org/abs/cond-mat/9604116) discusses the role of coupling sequences in one-dimensional models.

[Lee-Yang zeros for substitutional systems](https://arxiv.org/abs/cond-mat/9902052) studies zeros of partition functions for structured couplings.

[Lean statements and supporting proofs](../Spins/Field.lean) · [Reproduce the experiments](../experiments/spins.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
