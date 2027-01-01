# One movable seed

**EE-151 · Combinatorial design**

> **For arbitrarily large n = 2^d, can the results of all pairwise matches be chosen so that swapping the first seed with one chosen seed, possibly itself, gives n−1 different champions of the same balanced knockout bracket?**

## The eight-player pattern

Fill all leaves of a complete binary tree of height $d$, placing one distinct player at each leaf. Each match advances its winner to the next level. Pairwise outcomes are fixed before the draw. Number the players and seed slots from zero.

Use the identity draw `01234567`. The following rows specify all the exceptions to the rule that smaller numbers win. Each listed opponent beats the player at left.

| Player | Larger numbers that beat this player |
| --- | --- |
| 0 | 1, 2, 3, 5, 6, 7 |
| 1 | 2, 4, 5, 6 |
| 2 | 3, 5 |
| 3 | 4, 5, 6 |
| 4 | 6, 7 |
| 5 | 6 |
| 6 | 7 |

Exchanging slots zero and one leaves the opening pair together. Exchanging zero and two changes the champion from one to three. Exchanging zero and three makes two win instead.

## A recursive constraint

All swaps within the first half leave the other finalist unchanged. If that finalist wins after two distinct swaps producing distinct opening pairs, we lose another possible champion. A recursive construction would have to coordinate each half with the finalist produced by the other half. Lean checks the eight champions and deduplicates them.

## Further reading

[Fixing a Tournament](https://theory.stanford.edu/~virgi/tournament3.pdf) studies when a player can be made champion by choosing a bracket.

[Lean statements and supporting proofs](../Brackets/Pivot.lean) · [Reproduce the experiments](../experiments/brackets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
