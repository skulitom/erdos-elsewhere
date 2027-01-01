# Enough upsets for everyone

**EE-150 · Extremal tournaments**

> **Rank 2^d players from strongest to weakest. Reverse some pairwise results from the rule that the stronger player wins. For every ε > 0 and all sufficiently large d, can at most (1/2 + ε)d² reversals make every player a possible champion of a balanced knockout tournament, allowing a different draw for each?**

## Count the shortfalls

Fill all leaves of a complete binary tree of height $d$, placing one distinct player at each leaf. Each match advances its winner to the next level. Pairwise outcomes are fixed before the draw. Number the players and seed slots from zero.

The player with $j$ weaker opponents needs at least $d-j$ extra wins when $j<d$. Each changed result adds one win to just one player. Summing gives the triangular lower bound, even if a reversed match also takes a needed win from its original winner.

## Eight names

Let 5 beat 0, let 6 beat 0 and 1, and let 7 beat 0, 1 and 2. Leave every other result unchanged. The order `03172456` gives 7 the title. It first beats 1, then 0, then 2. The order `03162745` gives 4 the title instead.

At sixteen players the analogous plan makes the last four beat respectively the first one, two, three and four. Exact search finds no winning bracket for players 10 and 11. Having enough wins does not ensure the right opponents survive long enough.

Lean checks an explicit list of eight seedings covering all champions in the small example. The script uses subset recursion for the larger one.

## Further reading

[Fixing a Tournament](https://theory.stanford.edu/~virgi/tournament3.pdf) studies when a player can be made champion by choosing a bracket.

[Lean statements and supporting proofs](../Brackets/Upsets.lean) · [Reproduce the experiments](../experiments/brackets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
