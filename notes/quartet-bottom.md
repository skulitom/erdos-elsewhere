# Protecting the least frequent leaves

**EE-513 · Tree shape statistics**

> **In a rooted full binary tree, four leaves form a team if their lowest common ancestor splits them two on each side. Give each leaf a score equal to the number of teams containing it. For every n ≥ 1 and 0 ≤ k ≤ n, is the sum of the k smallest scores maximized by the n-leaf tree that splits as evenly as possible at every fork?**

## Start with the least popular

At a fork with $a$ leaves on the left and $b$ on the right, add

$$(a-1)\binom b2$$

to the score of each left leaf. Choose its partner and then two leaves from the other side. The right-hand increment is $(b-1)\binom a2$. These are all the teams whose lowest common ancestor is this fork.

Split eight leaves four and four, then keep halving. Each leaf gets 18 teams at the root and one below. Split them three and five instead, halving each side as evenly as possible. The sorted scores are

$$14,14,14,15,15,20,20,20.$$

A few leaves have gained a team. The bottom three have lost 15 between them.

## A bound with the quantifiers reversed

Let $U(n,k)$ bound the best sum of the lowest $k$ scores. For a particular split, fixing $j$ leaves on the left gives an upper bound

$$U(a,j)+U(b,k-j)+j(a-1)\binom b2+(k-j)(b-1)\binom a2.$$

Use the minimum over feasible $j$, then the maximum over splits. This gives the tree builder an advantage because the two smaller trees may now be chosen separately for every value of $j$. Even so, the resulting bound agrees with a single tree in the tested range. [EE-514](quartet-top.md) turns the order of the scores around.

## Further reading

[Inducibility in binary trees and crossings in random tanglegrams](https://arxiv.org/abs/1601.07149) studies the frequency of induced shapes, including the team shape. Here we keep track of each leaf's contribution.

[Lean statements and supporting proofs](../Quartets/Bottom.lean) · [Reproduce the experiments](../experiments/quartets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
