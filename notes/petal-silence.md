# A swap the invariant cannot hear

**EE-328 · Random knots**

> **For a uniformly random permutation of the heights 0,…,2n, use them in traversal order in a (2n+1)-petal knot diagram. Let C be the coefficient of z² in its Conway polynomial. Let p_n be the probability that exchanging heights zero and one leaves C unchanged. Does n p_n tend to a finite positive limit?**

## Only two strands trade places

Rotate the word to put height zero at position zero. Suppose one is at position $j$. In the [crossing-pair formula](petal-spirals.md) a strict comparison can change only if it compares these two heights. The two kinds of shared-strand terms that change cancel in pairs when $j$ is odd and make no contribution when $j$ is even. The drop reduces to

$$\sum_{0<i<j<k\le2n}(-1)^{i+j+k+1}\mathbf1\{v_i>v_k\}.$$

The experiment checks this identity against the full formula on all rooted lists with five, seven or nine petals.

## Count without drawing the knots

Read positions in increasing height order, omitting zero and one. Each position belongs to one of four groups by side of $j$ and parity. Up to a global sign, appending a left position adds the number of earlier even right positions minus the number of earlier odd right positions, negated if the left position is odd. Appending a right position adds nothing yet.

Store a histogram indexed by the four group sizes. Removing the last letter of a particular group gives a shorter word, with multiplicity equal to the size of that group. This yields an exact zero count for each $j$. At $n=4$ there are 23,264 silent exchanges among the 40,320 rooted lists.

## Further reading

[The Distribution of Knots in the Petaluma Model](https://arxiv.org/abs/1706.06571) uses swaps of consecutive heights to study the distribution of knot invariants.

[Invariants of Random Knots and Links](https://arxiv.org/abs/1411.3308) derives the signed crossing-pair formula for the Casson invariant in the Petaluma model.

[Lean statements and supporting proofs](../Petals/Chance.lean) · [Reproduce the experiments](../experiments/petals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
