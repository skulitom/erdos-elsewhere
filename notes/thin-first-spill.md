# Every cell at the first escape?

**EE-275 · Chip firing**

> **On {−n,…,n}² a site with at least four grains sends one to each of its four neighbors. Grains sent outside disappear. Start with two grains per site and add one grain at the center at a time, stabilizing after each. For every n ≥ 1, does every site topple during the first avalanche that loses grains, with each boundary site toppling exactly once?**

## Why two grains?

One arriving grain raises a fresh site to three. A second forces a toppling. Propagation along an outer row could therefore depend on lateral support from a neighbor, even if grains have reached the row directly from inside.

At radius two the first loss occurs at addition ten. The associated avalanche topples all 25 sites, making 31 topplings in total. Its boundary loses 20 grains. Each corner contributes twice because two of its neighbors are outside.

## Distinguishing the avalanche from the pile's history

The Lean definition uses least action. An odometer records the total number of topplings at each site. Any nonnegative counts leaving all heights at most three must dominate the legal toppling counts. Otherwise the first legal toppling exceeding its allowance would require at least four grains at a site already bounded above by three using all the neighbors' allowances. Boundary loss sums the counts on all four edges, including each corner twice.

Taking the difference between odometers immediately after and before the first spill isolates its activity. Counting cumulative topplings alone would not show that an interior site participated in this particular avalanche.

## Further reading

[Growth Rates and Explosions in Sandpiles](https://arxiv.org/abs/0901.3805) studies the effect of adding particles to a background in the abelian sandpile model.

[Lean statements and supporting proofs](../Avalanches/Wave.lean) · [Reproduce the experiments](../experiments/avalanches.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
