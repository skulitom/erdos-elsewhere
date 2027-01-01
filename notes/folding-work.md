# Moving paper

**EE-064 · Computational origami**

> **Start with n unit panels in a straight strip. At width w, turn over all layers of the leftmost or rightmost k columns onto the next k, where 1 ≤ 2k ≤ w and k is integral. Pay one unit for each individual panel carried by the fold. Is there an absolute C such that every strip can be folded into a single stack for cost at most Cn?**

## A seven-panel route

Write down the column heights in order. A left fold of length two reverses the first two entries and adds them to the next two, coordinate by coordinate.

| Heights after the step | End and length | Cost |
| --- | --- | --- |
| 1 1 1 1 1 1 1 | Start | 0 |
| 2 2 1 1 1 | Left 2 | 2 |
| 4 1 1 1 | Left 1 | 2 |
| 5 2 | Right 2 | 2 |
| 7 | Right 1 | 2 |

Taking the largest possible length at each step forces lengths 3, 2 and 1. The first step costs three. Of the two ways to halve the resulting profile the cheaper moves three panels, and either choice leaves stacks of heights three and four. So the best such route costs nine.

## What controls the total?

A fold reducing the width by $k$ carries at least $k$ panels. Summing gives the lower bound $n-1$. For an upper bound take $k=\lfloor w/2\rfloor$ and choose the lighter of the two disjoint end blocks. This costs at most $n/2$ per step and reaches width one within $\lceil\log_2 n\rceil$ steps.

Heights alone determine future costs. The experiment caches the least remaining cost for each profile and minimizes over both ends and every legal length. Lean checks legality, cost and terminal stack for the displayed route.

## Further reading

[When Can You Fold a Map?](https://people.csail.mit.edu/edemaine/papers/MapFolding/paper.pdf) describes simple folds and the all-layers model. We put a cost on the mass moved by an end fold.

[Lean statements and supporting proofs](../Folds/Work.lean) · [Reproduce the experiments](../experiments/folds.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
