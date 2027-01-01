# A row sum that oscillates

**EE-343 · Dynamical combinatorics**

> **In a word of T and B with no prefix containing more B than T, mark the first nonempty prefix with equal counts. Delete the initial T. If marked, change the B that ended that prefix to T and append B. Otherwise append T. With m+2 T and m B, score a word by the sum of the one-based positions of B. For each m ≥ 2, is the greatest score difference between two words on the same orbit ⌈(m+1)(m+2)/3⌉?**

## Row sums

Over all ballot words, the smallest possible score comes from putting B at positions $2,4,\ldots,2m$. The largest comes from putting all the B at the end. This gives an immediate upper bound of $m(m+3)/2$ for the swing. Those two words need not lie on one [promotion orbit](long-promotion.md).

With seven T and five B, start at TTTTTTBTBBBB. Its bottom row contains labels $7,9,10,11,12$, summing to 49. After 25 promotions the word is TTTBBBTBTTTB and the labels $4,5,6,8,12$ sum to 35. This realizes 14 of the available 20 points.

## A local constraint

Between consecutive drops to the bottom row the score decreases by five on each move in this example. More generally the change at any move is determined by the [position of the first match](promotion-exits.md). Summing those changes over **part** of an orbit asks for their largest cumulative imbalance. A bound on the full-cycle average alone would miss that imbalance.

## Further reading

[Orbit lengths for promotion on 2-row and near-hook tableaux](https://arxiv.org/abs/2510.03671) studies promotion orbits, including families with the bottom row fixed.

[Lean statements and supporting proofs](../Promotion/Spread.lean) · [Reproduce the experiments](../experiments/promotion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
