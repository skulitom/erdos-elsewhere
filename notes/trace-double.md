# Breaking up the alternation

**EE-457 · Deletion channels**

> **For a binary word of length n, let C(d) count ordered pairs of d-element position sets whose separate deletions leave identical words. Include pairs of a set with itself. For every n ≥ 4 is there a minimizer of C(2) with this property? Cut between every pair of equal neighbors. Every resulting piece has length at least two, and after adding one to the length of each piece except the first and last, the adjusted lengths differ by at most one.**

## Two kinds of confusion

In `0101`, erasing any adjacent pair leaves `01`. In `0110` the repeated middle bit creates a different ambiguity. Erasing one of those two bits and the first bit gives the same result whichever middle bit was used. The ordered collision counts are 12 and 10 respectively.

## Why an extra unit?

With one repeat, its two equal letters sit on opposite sides of the cut. This can extend an ambiguity across the end of an alternating piece. An interior piece has two such neighbors, a terminal piece just one.

At length fourteen the split `01010 | 0101 | 10101` gives three equal adjusted lengths. The question asks for at least one well-spaced minimizer, leaving room for ties at a different number of cuts.

## Further reading

[The Input and Output Entropies of the k-Deletion/Insertion Channel](https://arxiv.org/abs/2202.03024) studies conditional entropies of deletion and insertion channels. The collision counts here use multiplicities of surviving words.

[Lean statements and supporting proofs](../Traces/Double.lean) · [Reproduce the experiments](../experiments/traces.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
