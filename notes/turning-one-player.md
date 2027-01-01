# Reversing one move against the field

**EE-296 · Sensitivity of optimal play**

> **A tournament matrix A has diagonal zero and opposite signs ±1 in each pair of off-diagonal positions. Call a probability vector p secure when Ap ≤ 0 entrywise. Choose the signs above the diagonal independently and fairly. Negate every entry in row zero and column zero. Is the expected size of the symmetric difference between the old and new secure supports bounded above and below by positive constants times √n for all sufficiently large n?**

## A paired experiment

Solve one game. Reverse every contest involving move zero and solve the changed game. The two games separately have exactly the same distribution, so comparing average support sizes would reveal nothing about the change.

For a three-cycle $0\to1\to2\to0$ the original strategy uses every move. After the reversal move one defeats both others. The symmetric difference has size two.

## A constraint on entry

If zero had no weight and had a strictly negative score against the old strategy, that score becomes strictly positive. The scores of all the other moves against the same strategy are unchanged. So the old vector fails the security test solely at zero. This argument does not determine how many other weights have to change.

The experiment shares its random matrices with [EE-295](choosing-the-same-move.md). For each pair it counts the changes directly. The stated means are sample estimates.

## Further reading

[The Distribution of Optimal Strategies in Symmetric Zero-sum Games](https://arxiv.org/abs/1611.06845) studies the distribution of the set of actions used in optimal play.

[Computing Possible and Necessary Equilibrium Actions (and Bipartisan Set Winners)](https://arxiv.org/abs/2104.14317) examines how control over game entries can affect equilibrium actions.

[Lean statements and supporting proofs](../Equilibria/Switch.lean) · [Reproduce the experiments](../experiments/equilibria.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
