# Two peaks on a ring

**EE-338 · Extremal random walks**

> **Label m sites of a 2m-cycle + and m sites −. A walk steps clockwise with probability 2/3 at + and 1/3 at −, and otherwise steps counterclockwise. Let K be the mean number of steps to first hit a target when start and target are independent stationary draws, counting zero for a match. For m ≥ 4 is K maximized by a run of ⌊m/2⌋ pluses, as many minuses, a run of ⌈m/2⌉ pluses and as many minuses, in that cyclic order?**

## Separate the starting point and target

Use the [conductance formula](single-drift.md). The proposed landscape has two peaks, separated by two valleys. When $m$ is even the peaks are equally high. A stationary start near one and a target near the other require a trip through a region of low conductance.

| $m$ | One peak | Proposed split | Alternating |
|---|---:|---:|---:|
| 3 | 5.643 | 6.350 | 6.500 |
| 4 | 9.700 | 12.625 | 11.750 |
| 5 | 14.435 | 20.196 | 18.500 |
| 6 | 19.643 | 33.205 | 26.750 |

The first row explains the cutoff. With three pluses the proposed split $1+2$ loses to strictly alternating signs.

## Which symmetry should break?

For odd $m$ we can instead put the extra upward step in one peak and the extra downward step in the other. This makes the peak heights equal and the valleys unequal. The experiment includes both orders and every other arrangement up to rotation.

## Further reading

[The Role of Kemeny’s Constant in Properties of Markov Chains](https://arxiv.org/abs/1208.4716) relates mean hitting times to resistance and Kemeny’s constant.

[Lean statements and supporting proofs](../Drifts/Peaks.lean) · [Reproduce the experiments](../experiments/drifts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
