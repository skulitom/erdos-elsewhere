# Read the stack

**EE-067 · Permutation patterns**

> **Label n ≥ 1 panels from 0 to n−1. Repeatedly turn the outer k columns at either end over the next k until one stack remains. Each turn reverses the k columns and the layers in each, placing moving layers on top. Is every strictly increasing subsequence read from top to bottom of length at most ⌊(3n+2)/4⌋?**

## Keep three, lose one

A stack $A$ occupies the first column. Immediately to its right are four fresh one-layer columns $b,c,d,e$, with further columns allowed. Fold from the left with lengths $2,1,1$. If the top layer is written first and $\bar A$ denotes reversal, the first few columns evolve as follows.

$$
\begin{aligned}
A\mid b\mid c\mid d\mid e
&\to bc\mid \bar A d\mid e\\
&\to cb\bar A d\mid e\\
&\to dAbce.
\end{aligned}
$$

Remove $d$ and keep the best increasing subsequence of $A$, followed by $b,c,e$. This adds three labels. Lean verifies the identity for an arbitrary stack and an arbitrary tail.

For starting widths one through four, use the orders $0$, $01$, $201$ and $2013$. These are attained by doing nothing, folding the left panel over the right, folding left by one then right by one, and folding left by one three times, respectively. Their increasing subsequences have lengths $1,2,2,3$. Adding four at a time proves the proposed bound would be sharp.

## Check by enumeration

The experiment merges histories with identical lists of ordered columns. For each final order it computes the longest increasing subsequence by keeping the smallest possible last label at each length. For ten panels one order is

$$ 8,4,0,1,2,3,5,6,7,9. $$

Omit the initial two labels to read eight in order. At fifteen panels the search visits 99,044 distinct terminal permutations. No increasing subsequence is longer than eleven.

## Further reading

[Stamp Folding Problem](https://mathworld.wolfram.com/StampFoldingProblem.html) introduces the classical enumeration of folded strips. The question uses all-layer overfolds and measures how much order they preserve.

[Lean statements and supporting proofs](../Folds/Stack.lean) · [Reproduce the experiments](../experiments/folds.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
