# Choosing the crossing to change

**EE-326 · Knot diagrams**

> **For a permutation of the heights 0,…,2n, use them in traversal order in a (2n+1)-petal knot diagram. Let C be the coefficient of z² in its Conway polynomial. For n ≥ 2, must there be some j in 0,…,2n−1 such that exchanging heights j and j+1 decreases C by at most n−1, counting an increase as a negative decrease?**

## Local stakes

Swapping consecutive height labels changes only how the two corresponding strands cross. There are $2n$ available swaps. The lowest and highest strands do not count as consecutive.

With seven petals take $0,3,6,2,5,1,4$. The [crossing sum](petal-spirals.md) gives five. Every one of the six swaps gives three. The same arithmetic progression with step $n$ has constant drop $n-1$ in the calculations through 25 petals.

## Some exchanges are much worse than others

At nine petals a single exchange can cost four, already larger than the proposed guarantee of three for a well-chosen exchange. Take $0,5,8,4,1,6,2,7,3$. In order of the lower label $j$, the drops are

$$4,\ 3,\ 3,\ 4,\ -2,\ 3,\ 3,\ 3.$$

So the total drop can exceed the total on the spiral, $8\cdot3=24$, even when a safe choice exists. A simple average over the exchanges would miss the point.

## Further reading

[Invariants of Random Knots and Links](https://arxiv.org/abs/1411.3308) derives the signed crossing-pair formula for the Casson invariant in the Petaluma model.

[The Distribution of Knots in the Petaluma Model](https://arxiv.org/abs/1706.06571) uses swaps of consecutive heights to study the distribution of knot invariants.

[Lean statements and supporting proofs](../Petals/Descent.lean) · [Reproduce the experiments](../experiments/petals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
