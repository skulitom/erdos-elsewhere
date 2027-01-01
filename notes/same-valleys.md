# How many landscapes share a barcode?

**EE-245 · Inverse persistence**

> **Permute heights 0,…,n−1 on a path. Flood upward, recording a pair (birth,death) whenever two components merge, with the younger minimum dying at the merge height. Omit zero-length pairs and the global minimum. For r ≥ 1 and n ≥ 2r−1, is the maximum number of permutations giving any one barcode with r−1 pairs exactly (2r)^(n−2r+1) · 2^(r−1) · (r−1)!?**

## Reading a death directly

For a positive height $x$, look each way to the first lower height. On each available side record the maximum on the intervening segment including $x$. The smaller of those two barriers is the first level at which $x$ can see an older component. An immediate lower neighbor gives a zero-length interval.

The path $0,4,1,3,2$ gives $(1,4)$ and $(2,3)$. At level three the valleys at one and two meet. At level four their survivor meets zero.

## A proposed extremizer

Let all $r$ minima appear first, then use the next $n-2r+1$ levels to extend existing components. Finally, merge in decreasing order of the surviving younger minima. Each extension has up to $2r$ choices of an oriented end. A merge with $j$ components present has at most $j-1$ choices of older partner and two orientations. The counting issue is whether different histories give different final paths and when these bounds can be attained together.

## Further reading

[The Fiber of the Persistence Map for Functions on the Interval](https://arxiv.org/abs/1706.06059) studies functions on an interval with a prescribed persistence barcode.

[Lean statements and supporting proofs](../Valleys/Fibers.lean) · [Reproduce the experiments](../experiments/valleys.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
