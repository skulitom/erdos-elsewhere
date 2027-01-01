# Connecting two landscapes by reversals

**EE-248 · Topological data analysis**

> **Permute heights 0,…,n−1 on a path. Flood upward, recording a pair (birth,death) whenever two components merge, with the younger minimum dying at the merge height. Omit zero-length pairs and the global minimum. Suppose two permutations agree at both endpoints and have the same barcode both for the given heights and after replacing each height x by n−1−x. Can one be transformed into the other by reversing contiguous interior blocks while preserving both barcodes at every step?**

## Look from both directions

Rising water sees the minima. Complementing the ranks lets the second flood see the maxima. The following three paths have the same endpoint values, the same first barcode $\{(1,5),(3,4)\}$ and the same complemented barcode $\{(1,2)\}$.

$$
\begin{aligned}
0&,\ 4,\ 3,\ 5,\ 2,\ 1\\
0&,\ 2,\ 5,\ 3,\ 4,\ 1\\
0&,\ 2,\ 4,\ 3,\ 5,\ 1
\end{aligned}
$$

Reverse all four interior entries, then reverse the final three interior entries. The intermediate step is essential for this particular pair since no single reversal takes the first row to the last.

## The search

Group permutations by their two endpoints and two lists of bars. In each group start with one order and follow every reversal whose result is still in the group. The script also tries arbitrary two-position exchanges. They allow long jumps but can break a nested pair of extrema that would survive reversing the whole block.

## Further reading

[The Fiber of the Persistence Map for Functions on the Interval](https://arxiv.org/abs/1706.06059) studies functions on an interval with a prescribed persistence barcode.

[The fiber of persistent homology for trees](https://arxiv.org/abs/2303.16176) explores the inverse problem on geometric trees.

[Lean statements and supporting proofs](../Valleys/Reverse.lean) · [Reproduce the experiments](../experiments/valleys.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
