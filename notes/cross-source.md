# The intersection discount

**EE-276 · Discrete potential theory**

> **On {−n,…,n}² start with three grains per site. A site with at least four sends one to each of its four neighbors, losing grains that leave the square. Add one grain to every site in the central row and stabilize. In a fresh trial add one to every site in the union of the central row and column, counting their intersection once. Are the center toppling counts n+1 and 2n+1 respectively for all n ≥ 1?**

## A one-grain difference

At radius four the central row alone leads to five center topplings. By symmetry the column alone does too. Their union leads to nine. Counting the whole avalanche gives 213 topplings for a row and 357 for the cross, so the proposed correction by one is very specific to the center.

## A useful ordering

The row source is pointwise bounded by the cross source. Any toppling vector that suffices for the cross also suffices for the row, giving an inequality between their least stabilizing vectors. The proposed equalities need finer information about how the two arms redistribute their load.

The Lean definition uses least action. An odometer records the total number of topplings at each site. Any nonnegative counts leaving all heights at most three must dominate the legal toppling counts. Otherwise the first legal toppling exceeding its allowance would require at least four grains at a site already bounded above by three using all the neighbors' allowances. Boundary loss sums the counts on all four edges, including each corner twice.

## Further reading

[Growth Rates and Explosions in Sandpiles](https://arxiv.org/abs/0901.3805) studies the effect of adding particles to a background in the abelian sandpile model.

[Lean statements and supporting proofs](../Avalanches/Cross.lean) · [Reproduce the experiments](../experiments/avalanches.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
