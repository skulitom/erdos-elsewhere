# One day of grace

**EE-040 · Cyclic scheduling**

> **Each of finitely many workers has a prescribed positive number of shifts, adding up to N. Repeat a roster of N days, with one worker per day. Can it always be arranged so that every gap between successive shifts of a worker with m shifts is between ⌊N/m⌋−1 and ⌈N/m⌉+1 days, inclusive?**

## Six days

Give A one day, B two and C three. For exact rounding, C would have to occupy one parity, leaving a single parity for everybody else. B needs two days at distance three, which have opposite parity. The six-day word `CBCBCA` instead gives gaps 2 and 4 to B. The others hit their averages exactly.

## A construction with a weaker guarantee

For each worker place $m$ evenly spaced appointments on a unit circle, choosing phases to avoid all ties. Read the appointment labels in order. Fix two successive appointments of the same worker, who has $m$ of them. Each other worker $j$ contributes either $\lfloor m_j/m\rfloor$ or $\lceil m_j/m\rceil$ events between them. The roster gap is one plus the sum of those contributions.

For $k\ge2$ workers the deviation from $N/m$ is strictly less than $k-1$. Integrality therefore gives the rounded bounds with $k-2$ days of grace. In particular the proposed one-day allowance suffices for three workers. The single-worker case is immediate.

## How to check a quota list

For each quota, enumerate the subsets of days that respect the gap bounds, including the gap across the end. Pick disjoint subsets, starting with the smallest menu. Equal quotas still correspond to different workers. Singletons can use whatever days remain. This exact search is what the script does.

Lean uses a list with the desired multiplicities as input. A permutation preserves every quota. The proofs check the six-day example and show that enlarging the allowed tolerance preserves feasibility.

## Further reading

[Finding Optimally Balanced Words for Production Planning and Maintenance Scheduling](https://user.eng.umd.edu/~jwh2/papers/Herrmann.IIE.Transactions.2011.pdf) studies balancing a periodic sequence with prescribed proportions.

[Proof of the Density Threshold Conjecture for Pinwheel Scheduling](https://arxiv.org/abs/2606.27104) concerns maximum gaps without fixed quotas. This question fixes the period, fixes the counts and also restricts short gaps.

[Lean statements and supporting proofs](../Rosters/Gaps.lean) · [Reproduce the experiments](../experiments/rosters.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
