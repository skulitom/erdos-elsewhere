# Two readings of a diagram

**EE-157 · Reconstruction of partitions**

> **Can arbitrarily many distinct Young diagrams, no two related by transposition, have identical hook length multisets and identical counts on every diagonal i+j = k, if no row length or column height occurs more than twice in any diagram?**

## A hook and a slant

Left-justify rows of positive, weakly decreasing lengths. Number the rows and columns from zero. A hook takes one square, every square to its right in its row and every square below it in its column. List the hook lengths with repetitions. Independently, count the squares on each line $i+j=k$.

Transposing the picture preserves both readings. But consider these two lists of row lengths.

- $(9,7,6,3,3,3,3,3)$
- $(9,9,4,4,4,4,2,1)$

Both have 8 rows and width 9, so they cannot be each other's transpose. They have the same hook multiset, and the common diagonal counts are $1,2,3,4,5,6,6,6,3,1$. Several rows repeat more than twice.

## The tighter test

Here is a second collision.

- $(11,9,9,8,8,6,4,3,3,2)$
- $(11,9,8,8,7,5,5,4,4,2)$

Each has 63 squares. No run of equal rows has length three. The drop between successive row lengths, including the final drop to zero, is at most two. These drops count columns of each positive height. Lean sorts both readings and checks both restrictions directly.

One way to search is to record the two endpoints $i$ and $i+\lambda_i$ of each row's half-open interval of diagonal indices. Within a fixed height only the multiset of right endpoints needs to be stored.

## Further reading

[Partitions with the same hook multiset](https://arxiv.org/abs/1501.01522) studies how to recognize conjugacy given agreement of hook lengths.

[Craven on character degrees](https://arxiv.org/abs/0709.0897) constructs large families sharing a hook multiset. Here the second reading and the multiplicity bounds must also survive.

[Lean statements and supporting proofs](../Hooks/Twins.lean) · [Reproduce the experiments](../experiments/hooks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
