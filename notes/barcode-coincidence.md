# How rarely do two floods agree?

**EE-246 · Random persistence diagrams**

> **Permute heights 0,…,n−1 on a path. Flood upward, recording a pair (birth,death) whenever two components merge, with the younger minimum dying at the merge height. Omit zero-length pairs and the global minimum. Let P(n) be the probability that two independent uniform permutations give the same multiset of pairs, and let H(n) = 1 + 1/2 + … + 1/n. Does H(n)² P(n)^(1/n) tend to 16?**

## Count both paths at once

A fixed barcode contributes the square of its fiber size. While exposing the heights in increasing order, keep track of the number $j$ of growing components. A proposed recurrence uses three transitions.

| Change | Weight | Reason |
| --- | --- | --- |
| $j$ to $j+1$ | $1$ | A common new minimum |
| $j$ to $j$ | $(2j)^2$ | Independent choices of ends |
| $j$ to $j-1$ | $4\sum_{i=1}^{j-1}i^2$ | Same dying minimum, independent older partners |

Start after the first vertex at one component and end at one. The two paths have the same ordered list of surviving birth ranks at each step, even if their physical arrangements differ.

## Where sixteen comes from

Consider histories that rise to $m$ components, wait there, then merge all the way down. The logarithm of their weight has leading terms $2n\log(2m)-m\log m+O(m+\log m)$. Optimizing suggests $m$ near $2n/\log n$. Dividing by $(n!)^2$ and taking the $n$th root suggests $16/(\log n)^2$. Bounding the effect of less orderly histories is part of the problem.

## Further reading

[The fiber of persistent homology for trees](https://arxiv.org/abs/2303.16176) explores the inverse problem on geometric trees.

[Lean statements and supporting proofs](../Valleys/Agreement.lean) · [Reproduce the experiments](../experiments/valleys.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
