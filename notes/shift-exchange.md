# The shift exchange

**EE-041 · Combinatorial reconfiguration**

> **A cyclic roster of N days gives one worker each day. Call it valid when all gaps between successive duties of each worker with m duties lie in [⌊N/m⌋−1, ⌈N/m⌉+1]. Given two valid rosters with identical quotas, can one reach the other by swapping adjacent days, including the last and first, keeping every intermediate roster valid?**

## A tiny obstruction that disappears

With two appearances each of A, B and C, perfect spacing forces a period of three. Exchanging two neighbors in `ABCABC` introduces gaps of two and four, so the roster is frozen under that stricter rule. With a day of grace there is a path

$$ \text{ABCABC}\;\longrightarrow\;\text{ACBABC}\;\longrightarrow\;\text{ACBACB}. $$

Day zero stays labeled throughout the question. A rotation of the schedule counts as a different list unless the two lists already coincide.

## A tractable family

Suppose there are $k$ workers, all with quota $r$, and compare two rosters made by repeating a permutation $r$ times. Transform the first permutation into the second by ordinary adjacent swaps. For one such swap, apply it in each of the $r$ blocks, one block at a time.

An affected worker's position in each block has moved by either zero or one place in a fixed direction. Differences of these displacements are at most one in absolute value. Every gap is therefore in $[k-1,k+1]$, even across the last block. This gives a path of length at most $r\binom{k}{2}$.

## How the search works

Enumerate words in labeled positions. Sort the quota vector by relabeling workers once, discard invalid words, then run a breadth-first search with cyclic adjacent swaps in each quota class. No rotations are identified. The Lean proofs certify the three short words and the two swaps in the displayed path.

## Further reading

[Introduction to Reconfiguration](https://www.mdpi.com/1999-4893/11/4/52) surveys the problem of connecting valid solutions by small changes. This instance uses cyclic shifts of duty.

[Lean statements and supporting proofs](../Rosters/Swaps.lean) · [Reproduce the experiments](../experiments/rosters.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
