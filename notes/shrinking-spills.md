# The shrinking spill

**EE-273 · Abelian sandpiles**

> **On the square {−n,…,n}² a site with at least four grains sends one to each of its four neighbors, losing grains that leave the board. Start with three grains per site, add one at the center at a time and stabilize after each addition. Count a spill whenever an addition causes a positive loss. Is the jth spill always exactly 4(2n+3−2j) grains whenever j ≥ 1 and n ≥ 2j?**

## Which clock?

The first center grain excites the full board. At radius eight the additions numbered $1,5,17,29,49,89,121$ each incur a loss. Most intervening additions do not. By the ninth spill the loss has jumped back to 68, so a formula without any size condition cannot work.

If the conjecture holds, the first $j$ spills together lose $4j(2n+2-j)$ grains. The increment is the perimeter loss for a square whose side length has decreased by two at each spill.

## The formal model

The Lean definition uses least action. An odometer records the total number of topplings at each site. Any nonnegative counts leaving all heights at most three must dominate the legal toppling counts. Otherwise the first legal toppling exceeding its allowance would require at least four grains at a site already bounded above by three using all the neighbors' allowances. Boundary loss sums the counts on all four edges, including each corner twice.

## Further reading

[Growth Rates and Explosions in Sandpiles](https://arxiv.org/abs/0901.3805) studies the effect of adding particles to a background in the abelian sandpile model.

[Lean statements and supporting proofs](../Avalanches/Escapes.lean) · [Reproduce the experiments](../experiments/avalanches.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
