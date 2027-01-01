# The chance of choosing alike

**EE-295 · Random zero-sum games**

> **A tournament matrix A has diagonal zero and opposite signs ±1 in each pair of off-diagonal positions. Call a probability vector p secure when Ap ≤ 0 entrywise. Choose signs independently and uniformly above the diagonal in order n. If both players independently draw a move from the secure distribution for this same matrix, does n times their unconditional probability of choosing the same move tend to π?**

## Why might pi appear?

In these games the secure distribution is unique. The support, meaning the set of positive weights, is uniform among odd subsets under the fair random model. Its size is therefore typically close to $n/2$. The distribution within that set still matters.

Here is a heuristic. Imagine that the positive weights on $s$ moves behaved like the absolute values of independent standard normal variables divided by their sum. The ratio of the second moment to the square of the first absolute moment is $\pi/2$. In that model the sum of the squared weights would be close to $\pi/(2s)$, suggesting $\pi/n$ after accounting for the inactive moves. This comparison does not establish the limit or control rare games.

## Three moves

Six of the eight labelled tournaments have a move that beats both others. The remaining two are cycles, with all weights $1/3$. The mean collision probability is $5/6$, so the scaled value is $5/2$. The larger examples in the experiment use an integer tableau to solve each game and recheck every opposing score.

## Further reading

[The Distribution of Optimal Strategies in Symmetric Zero-sum Games](https://arxiv.org/abs/1611.06845) studies the distribution of the set of actions used in optimal play.

[Lean statements and supporting proofs](../Equilibria/Collision.lean) · [Reproduce the experiments](../experiments/equilibria.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
