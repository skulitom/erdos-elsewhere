# Missing sums in the spectrum

**EE-425 · Algebraic combinatorics**

> **In a Young diagram of n squares (left-justified rows of nonincreasing lengths) add column minus row over the squares. Let Mₙ count the integers from −n(n−1)/2 to n(n−1)/2 absent from these totals. Does Mₙ/n^(3/2) tend to 4/3?**

## Peaks and holes

The sums are the distinct adjacency eigenvalues of the transposition graph on permutations, counted here without multiplicity. A row of length $n-k$ followed by a partition of $k$ gives a deficit from the top in

$$ [k(n-k+1),kn]. $$

Indeed the lower rows contribute their own sum minus $k$. For $k$ below about $\sqrt n$, these intervals leave gaps of size roughly $n-k^2$. Summing them suggests $\frac23n^{3/2}$ near each end. Transposing a diagram reflects the sum through zero.

## The missing estimate

An interval is only an envelope. Its internal holes come from the smaller diagrams, and the larger intervals eventually overlap. To obtain the constant one must bound everything left over. The experiment gives ratios 2.090 at 100, 1.842 at 400 and 1.750 at 800.

To compute exactly, store a bit at the sum plus $\binom n2$. Adding a longest row of length $b$ to size $n-b$ shifts this bit by $n(b-1)$. Process $b$ in increasing order, allowing repeats.

## Further reading

[Spectrum of the Transposition graph](https://arxiv.org/abs/2204.03153) discusses the partition description of the spectrum.

[Proof of a conjecture on eigenvalues of transposition graph](https://arxiv.org/abs/2506.14419) establishes a central interval of consecutive eigenvalues.

[Lean statements and supporting proofs](../Contents/Gaps.lean) · [Reproduce the experiments](../experiments/contents.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
