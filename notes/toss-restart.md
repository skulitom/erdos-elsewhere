# Does an optimal rule eventually repeat?

**EE-522 · Decision trees**

> **Toss a coin with head probability 1/3 independently and use only its history to choose among m ≥ 2 faces. At each time, the unconditional probability of stopping then with a given face must be the same for every face. Let F(h) be the minimum expected tosses used by time h, allowing unresolved histories at h. Must integers d > 0, a ≥ 0 and 0 ≤ b < 3ᵈ exist such that 3ᵈF(h+d) = a + bF(h) for all sufficiently large h?**

## Is it worth waiting?

For four faces and three tosses the word weights are $1,2,2,4,2,4,4,8$ in units of $1/27$. Give each face four units, leaving $1,2,8$. This is best if the fourth toss is the last one we pay for.

Instead wait four tosses. The rule in [EE-521](toss-deadline.md) can give 20 units to each of four faces, or 16 units to each of five. Either way one unit out of 81 is left. Restarting on this one word gives an expected cost $u=4+u/81$, hence $u=81/20$. The candidate recurrence would imply a rational limiting cost even when the best policy is much harder to see.

## A small table of predictions

Each row gives $(d,a,b)$ and the first $h$ from which the recurrence fits the finite search. A few matches cannot establish eventual repetition.

| Faces | $d$ | $a$ | $b$ | First $h$ |
|---:|---:|---:|---:|---:|
| 2 | 2 | 18 | 1 | 0 |
| 3 | 2 | 26 | 1 | 1 |
| 4 | 4 | 324 | 1 | 3 |
| 5 | 4 | 324 | 1 | 0 |
| 6 | 4 | 404 | 1 | 5 |
| 7 | 6 | 3702 | 1 | 5 |

The script tries possible common payouts. At a fixed payout it uses the largest denominations first. Compared with any other way to pay that much, its remainder can be obtained by splitting larger leftover words into equal halves, repeatedly if needed. To see this, count the mass used at or above each power of two. The largest-first procedure maximizes each such count. Split the excess high words of the other remainder one level at a time. Any future plan on unsplit words can be copied on their matching halves by using the same continuation on both.

For pruning, the search takes the best payout at each future deadline separately. Asking a policy to achieve all these payouts at once would be optimistic, so their residual costs give a lower bound.

## Further reading

[Interval Algorithm for Random Number Generation: Information Spectrum Approach](https://arxiv.org/abs/1904.09782) studies exact random generation. This question enforces equal payouts separately at each stopping time.

[Lean statements and supporting proofs](../Tosses/Restart.lean) · [Reproduce the experiments](../experiments/tosses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
