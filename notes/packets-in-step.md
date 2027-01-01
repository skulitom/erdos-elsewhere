# A ceiling for every cycle type

**EE-233 · Permutation patterns**

> **Interleave A = (n+1,…,2n) and B = (1,…,n) in order, keeping the number of A cards at least that of B cards in every prefix. Regard the deck as a permutation from positions to labels. For every partition of 2n into r parts all at least two, can one realize those cycle lengths while keeping A's lead at most r+1?**

## Running the deck as a map

The word AABABBAB gives the deck $5,6,1,7,2,3,8,4$. Follow the labels as pointers from positions. The cycles are $(1\,5\,2\,6\,3)$ and $(4\,7\,8)$, and the lead never exceeds two. Lean subtracts one from all labels and positions.

The $i$th B must come after at least $i$ cards from A. The $i$th A comes before B has played $i$ times, so its position is at most $2i-1<n+i$. This explains why parts of size one are excluded.

## The extra unit matters

When the ceiling is one, strict alternation is forced. On six cards this gives two 3-cycles, while AABBAB gives a single 6-cycle and reaches height two. A construction for a list of parts must control the running lead while joining the cycles. Concatenating two deck words changes the packet boundary and can change both cycle structures.

## Further reading

[Applications of Symmetric Functions to Cycle and Subsequence Structure after Shuffles](https://arxiv.org/abs/math/0102176) develops cycle counts for related shuffling models.

[Lean statements and supporting proofs](../Riffles/Types.lean) · [Reproduce the experiments](../experiments/riffles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
