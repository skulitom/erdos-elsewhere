# The cost of more changes

**EE-518 · Permutation tours**

> **Number p squares cyclically from 0, with p prime. Let v swap 2k disjoint pairs of cyclic neighbors, k ≥ 1, fixing every other square. Can at most 2⌊kp/(2k+1)⌋ shifts t modulo p make i ↦ v(i)+t modulo p a single cycle?**

## Four can do better than two

Start swaps at $0,2,5,8$ among eleven squares. The resulting permutation gives eight complete tours, versus a maximum of six from two swaps. For thirteen squares the proposed ceiling for four swaps rises to ten, but the search only reaches eight. So equality at every prime would ask too much.

A complete tour at an odd prime is an even permutation. A product of an odd number of disjoint swaps is odd, and a rotation cannot change that. Hence the parameter $2k$. Moreover changing $t$ to $-t$ preserves the cycle counts. Indeed $v$ is its own inverse and conjugating the inverse tour by $v$ gives the tour with opposite shift.

## Where to look for an upper bound

Ignore unmarked squares on the original nonzero-shift tour, retaining the $4k$ endpoints of swaps in their cyclic order. At each one, go instead to the successor of its partner. All the skipped squares lie on the resulting arcs, so this shortened permutation has the same number of circuits.

The two-chord criterion in [EE-517](seam-two.md) is the smallest case. For many chords, can one count the shifts where the shortened permutation breaks into several circuits? The search lists the gaps between successive swap starts. Each gap is at least two and their sum is $p$. Rotations and reversal give the same number of wins.

## Further reading

[Cutting sequences on square-tiled surfaces](https://arxiv.org/abs/1605.05659) gives background on square-tiled surfaces. This question limits the top gluing to a matching of neighboring squares.

[Lean statements and supporting proofs](../Seams/Many.lean) · [Reproduce the experiments](../experiments/seams.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
