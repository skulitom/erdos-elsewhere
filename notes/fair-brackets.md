# Nearly level players

**EE-149 · Random tournaments**

> **In a deterministic tournament on n = 2^d players each player beats either n/2 or n/2−1 opponents. Seed a balanced knockout bracket uniformly. If pᵢ is player i’s chance of winning, does the maximum of |n pᵢ − 1| over all such tournaments and players tend to zero as d grows?**

## What is random?

Fill all leaves of a complete binary tree of height $d$, placing one distinct player at each leaf. Each match advances its winner to the next level. Pairwise outcomes are fixed before the draw. Number the players and seed slots from zero.

At four players anyone with only one win is already excluded, because the champion must beat two different opponents. At eight players there are six possible opponents besides a player and that player's first-round opponent. The next opponent is selected by a match between two of those six. Conditional on that first win the remaining field has changed, even if only slightly.

## Exact extremes at eight

Fix the candidate as player zero. Up to permutation of the other labels the players beaten by zero may be taken first. For each of the two camps, enumerate the internal tournaments up to relabeling. Then try every orientation between camps and retain only the allowed win counts.

For a given tournament, recursively split each set of entrants between left and right halves. Multiply counts of their possible champions and award each product to the winner of that final pairing. This counts all labeled leaf orders, including permutations corresponding to swaps of children. At eight players the two ranges even overlap. Some players with three wins are more likely to take the title than some with four.

Lean counts the leaf permutations directly and clears the common denominator before measuring the relative error.

## Further reading

[Generalized Kings and Single-Elimination Winners in Random Tournaments](https://arxiv.org/abs/2105.00193) studies when players can win in random tournaments. Here we hold the match results fixed and vary the draw.

[Lean statements and supporting proofs](../Brackets/Fair.lean) · [Reproduce the experiments](../experiments/brackets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
