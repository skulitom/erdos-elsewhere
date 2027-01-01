# The price of the cheapest pair

**EE-260 · Greedy algorithms**

> **In a full ordered binary tree put a given list of weights on the leaves from left to right. The cost is the sum of each weight times its depth, with the root at depth zero. For weights from {1,2}, repeatedly merge an adjacent pair of minimum sum, replacing it by that sum. For every tie choice, is the sum of all merge charges at most the optimal tree cost plus half the total weight?**

## Cheap now, expensive later

Start with four ones. Joining the middle two leaves $1,2,1$. The remaining charges are three and four. The total is nine, although a balanced tree costs only eight. At a larger scale, use the word $111122221111$. Appropriate minimum pairs give the successive charges

$$2,\ 2,\ 3,\ 3,\ 4,\ 4,\ 4,\ 4,\ 8,\ 12,\ 16.$$

The total is 62. The optimum is 56. The experiment maximizes over all greedy ties by recursion on the shorter list.

## Why normalize?

If weights represent frequencies, dividing the cost by their total gives the average number of comparisons. The question allows half a comparison of extra work, independent of how long the list becomes. A single wrong choice may affect several later merges, so accounting for the loss one step at a time requires care.

## Further reading

[On Conditional Branches in Optimal Decision Trees](https://arxiv.org/abs/cs/0611037) describes alphabetic decision trees and variations on their cost.

[Lean statements and supporting proofs](../Leaves/Adjacent.lean) · [Reproduce the experiments](../experiments/leaves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
