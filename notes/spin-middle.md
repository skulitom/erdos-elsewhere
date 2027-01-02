# An odd exception ends at twenty-two

**EE-450 · Finite spin systems**

> **Take 4r+2 binary spins around a ring with equally many strong and weak edges. Multiply 4 for equal neighbors on a strong edge, 2 for equal neighbors on a weak edge and 1 otherwise. Among edge words, is the total weight of assignments with exactly 2r+1 ones maximized by 11(01)^r00(10)^(r−1) for 1 ≤ r ≤ 5 and by alternation for every r ≥ 6, where 1 denotes strong?**

## Two repeated bonds

For six sites the proposal is `110100`. On ten sites it becomes `1101010010`. At every size the word is alternating except for one adjacent pair of strong bonds and one adjacent pair of weak bonds.

The ratio of the weight at the middle count in this word to that of the alternating word is as follows.

| Sites | Ratio |
| --- | --- |
| 6 | 1.094862 |
| 14 | 1.016620 |
| 22 | 1.000303 |
| 26 | 0.998982 |
| 34 | 0.998683 |

The late advantage of alternation is tiny. A comparison of the displayed candidates alone leaves out arrangements with many defects. Even a full comparison at size 26 would leave infinitely many larger rings.

## Further reading

[Aperiodic Ising Models](https://arxiv.org/abs/cond-mat/9604116) discusses the role of coupling sequences in one-dimensional models.

[Lee-Yang zeros for substitutional systems](https://arxiv.org/abs/cond-mat/9902052) studies zeros of partition functions for structured couplings.

[Lean statements and supporting proofs](../Spins/Middle.lean) · [Reproduce the experiments](../experiments/spins.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
