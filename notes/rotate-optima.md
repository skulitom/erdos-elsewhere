# Between the best shapes

**EE-259 · Rotation graphs**

> **For a full ordered binary tree with n unit-weight leaves, let the cost be the sum of leaf depths. A rotation changes ((A,B),C) to (A,(B,C)) or back at any node. If n = 3·2^r with r ≥ 1, is 2^(r−1) the smallest extra cost above optimum sufficient to join every two optimal trees by rotations?**

## Paying for a rotation

Moving from $((A,B),C)$ to $(A,(B,C))$ brings the leaves of $A$ one level closer to the root and pushes the leaves of $C$ one level farther away. The change is $|C|-|A|$.

On six leaves the optimum is 16. At a root split $3+3$, any root rotation costs at least one because one outer subtree has three leaves and the other has at most two. While the root split stays fixed one can rearrange each side, but a neutral route cannot reach an optimum with split $2+4$.

## Which paths to search

Build the graph whose vertices are all shapes with a fixed leaf count. Admit them in order of increasing cost. The first level where all optimal shapes lie in a common component gives the answer. The experiment computes this level by minimizing the largest cost seen so far, starting at one optimal shape.

## Further reading

[Practical estimation of rotation distance and induced partial order for binary trees](https://arxiv.org/abs/1610.06023) studies changes between binary tree shapes by rotations.

[Lean statements and supporting proofs](../Leaves/Barrier.lean) · [Reproduce the experiments](../experiments/leaves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
