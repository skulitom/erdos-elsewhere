# When is the next spill?

**EE-274 · Growth processes**

> **On the square {−n,…,n}² a site with at least four grains sends one to each of its four neighbors, losing grains that leave the board. Start with three grains per site, add one at the center at a time and stabilize after each addition. Count a spill whenever an addition causes a positive loss. Are there integers T(j) giving the addition number of the jth spill simultaneously for every n ≥ 2j and j ≥ 1, with T(j)/j² converging to a positive finite limit?**

## A clock with uneven ticks

The early values are $1,5,17,29,49,89,121,161,205,253$. The increments can decrease. Even a limit for the normalized time would not imply a regular spacing between successive events.

| Spill $j$ | Addition | Addition divided by $j^2$ |
| --- | ---: | ---: |
| 10 | 253 | 2.53 |
| 20 | 1125 | 2.8125 |
| 30 | 2753 | 3.059 |
| 40 | 4865 | 3.041 |

[EE-273](shrinking-spills.md) suggests a linear decrease in each successive loss. The issue here is why an avalanche reaching a more distant boundary would still be triggered on the same addition.

## Counting events

The Lean definition uses least action. An odometer records the total number of topplings at each site. Any nonnegative counts leaving all heights at most three must dominate the legal toppling counts. Otherwise the first legal toppling exceeding its allowance would require at least four grains at a site already bounded above by three using all the neighbors' allowances. Boundary loss sums the counts on all four edges, including each corner twice.

The index predicate lists exactly those addition numbers up to the specified time with strictly increasing cumulative loss. Requiring distinct entries prevents a single avalanche from being counted more than once.

## Further reading

[Growth Rates and Explosions in Sandpiles](https://arxiv.org/abs/0901.3805) studies the effect of adding particles to a background in the abelian sandpile model.

[Lean statements and supporting proofs](../Avalanches/Clock.lean) · [Reproduce the experiments](../experiments/avalanches.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
