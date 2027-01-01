# Three snapshots

**EE-032 · Sampling random walks**

> **Shuffle n up-steps and n down-steps uniformly, starting at zero, with n ≥ 2. Choose three distinct interior times in advance. Score the largest observed height, including the starting zero. Is the expected score always maximized by four odd gaps between successive observation times and endpoints, differing by at most two, with the two longer gaps opposite if there are two?**

## Why keep the gaps in order?

For four successive height increments $x,y,z,w$ summing to zero, define $P(x,y,z)=\max(0,x,x+y,x+y+z)$. Cycling the gaps changes the sampled maximum by exactly $x$ on the corresponding rotated path. The expected change vanishes because every step of the bridge has mean zero. Reversing time also preserves the average.

Arbitrary reordering fails. On eight steps, gaps $1,1,3,3$ give total 70, one below the alternating arrangement. Lean checks the three totals for eight steps, the rotation identity and the effect of reversing the signs.

## Counting in blocks

For gaps $a,b,c,d$, choose $i,j,k$ up-steps in the first three. The last block needs $n-i-j-k$ up-steps. Multiply the four binomial coefficients by $P(2i-a,2j-b,2k-c)$ and sum. Impossible counts contribute zero. The denominator $\binom{2n}{n}$ does not depend on the schedule.

The search puts a shortest gap first and considers one orientation of the two neighbors. It checks all remaining schedules. For $n=3$ even the mixed-parity choice $1,2,1,2$ ties an odd optimum. The proposal asks for existence.

## Further reading

[Controlling the time discretization bias for the supremum of Brownian Motion](https://arxiv.org/abs/1705.06567) studies sampling a continuous process for a threshold event. Parity plays a central role in this discrete bridge.

[Lean statements and supporting proofs](../Bridges/Gaps.lean) · [Reproduce the experiments](../experiments/bridges.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
