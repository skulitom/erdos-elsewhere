# The most expensive order

**EE-257 · Alphabetic coding**

> **In a full ordered binary tree put a given list of weights on the leaves from left to right. The cost is the sum of each weight times its depth, with the root at depth zero. Let C(w) be the minimum cost and U(n) the minimum for n unit weights. Among all orders of n ones and n copies of an integer k ≥ 2, does the alternating order maximize C with value (k+1)(n+U(n)) for every n ≥ 1?**

## Pair up or split?

In the alternating word, begin with an optimal tree on $n$ unit leaves. Replace every leaf by a pair of children of weights one and $k$. The new tree costs $(k+1)U(n)+(k+1)n$. This proves an upper bound on the alternating optimum. It still leaves two tasks. Show no clever regrouping improves that order and show no different order is harder.

With weights $4,1,4,1$, the balanced tree costs 20. In the order $4,4,1,1$ the depths $1,2,3,3$ give cost 18, saving two.

## Computing the optimum

Split the word into two nonempty consecutive pieces. The cost for that split is the sum of their optimal costs plus the total weight, since every leaf becomes one level deeper. Minimize over the split point. This recurrence also counts ties in [EE-258](fibonacci-trees.md).

## Further reading

[On Conditional Branches in Optimal Decision Trees](https://arxiv.org/abs/cs/0611037) describes alphabetic decision trees and variations on their cost.

[Lean statements and supporting proofs](../Leaves/Alternate.lean) · [Reproduce the experiments](../experiments/leaves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
