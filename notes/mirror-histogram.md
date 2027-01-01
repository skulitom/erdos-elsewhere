# One peak in the loop count?

**EE-251 · Enumerative statistical mechanics**

> **In each cell of an n by n grid pair the sides as NW and SE, or NE and SW. Join across shared sides. Let a(n,k) count boards with k closed circuits, ignoring open paths. Whenever k ≥ 1 and a(n,k) is positive, is a(n,k)² strictly greater than a(n,k−1) a(n,k+1)?**

## An asymmetric row

For a four-by-four room the counts in order of increasing circuit number are

$$32625,\ 25068,\ 6934,\ 860,\ 48,\ 1.$$

The row sums to $2^{16}$. Just one board squeezes in five circuits. This distribution asks how often each loop count occurs over all boards, without identifying rotated copies.

## Forget the finished part

Sweep in reading order. On the cut between processed and unprocessed cells, remember which exposed ends are already joined by a path on the processed side. Mark ends that lead to the outer boundary separately. Connecting an already paired pair closes a circuit. The remaining update just changes the pairing.

The script stores the generating polynomial for each such state as an integer with digit base $2^{n^2+1}$. An extra loop shifts one digit. Since no coefficient exceeds the number of complete boards, no carry can mix neighboring coefficients.

## Further reading

[Truchet Tilings and Renormalization](https://arxiv.org/abs/1103.6046) studies the curves produced by joining copies of two arc tiles.

[Lean statements and supporting proofs](../Mirrors/Counts.lean) · [Reproduce the experiments](../experiments/mirrors.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
