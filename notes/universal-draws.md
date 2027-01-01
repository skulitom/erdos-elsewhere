# A short list of draws

**EE-152 · Extremal set systems**

> **Can one fix at most Cn² balanced knockout draws on n = 2^d labeled players before knowing the results, so that in every tournament where each player beats n/2 or n/2−1 opponents, every possible champion wins at least one listed draw? C must be absolute.**

## A covering problem

Fill all leaves of a complete binary tree of height $d$, placing one distinct player at each leaf. Each match advances its winner to the next level. Pairwise outcomes are fixed before the draw. Number the players and seed slots from zero.

Each pair consisting of a field of results and one of its possible champions defines a set of successful draws. We need a family hitting every such set. Quantifier order matters. If the results were already known, one bracket per possible winner would suffice.

At four players take the usual ranking with the single exception that 3 beats 0. The win counts are $2,2,1,1$. Player 1 wins only when 0 faces 3 immediately. Relabeling forces every possible pairing into a universal list.

## The random-list benchmark

Suppose every possible champion has winning probability at least $c/n$ for some positive constant $c$. With $m$ independent draws the probability of missing a particular eligible player in a particular tournament is at most $\exp(-cm/n)$. A union bound over at most $n2^{\binom n2}$ such pairs would give a cubic list size. The question asks for a quadratic bound, so shared structure between these sets may be important.

The experiment verifies the small lower example and converts the eight-player counts into bracket counts. Swapping the two children independently at each of the $n-1$ internal nodes gives $2^{n-1}$ seedings with the same underlying bracket.

## Further reading

[Fixing a Tournament](https://theory.stanford.edu/~virgi/tournament3.pdf) studies when a player can be made champion by choosing a bracket.

[Generalized Kings and Single-Elimination Winners in Random Tournaments](https://arxiv.org/abs/2105.00193) studies when players can win in random tournaments. Here we hold the match results fixed and vary the draw.

[Lean statements and supporting proofs](../Brackets/Universal.lean) · [Reproduce the experiments](../experiments/brackets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
