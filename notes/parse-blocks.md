# Put the even leaves first

**EE-545 · Formal grammars**

> **Read the leaves of an ordered full binary tree from left to right. Write a at even depth and b at odd depth, with the root at depth zero. Let P(w) count trees giving the word w. Among all words with i copies of a and j copies of b, is P always maximized by the word consisting of all i copies of a followed by all j copies of b?**

## A tree behind each parse

Let $P_a$ and $P_b$ be the counts with the starting depth even and odd, respectively. A root can be a leaf of its own color. Otherwise its two ordered children have the other color. For a word of length at least two this gives

$$P_a(w)=\sum_{w=uv,\ u,v\ne\varnothing} P_b(u)P_b(v),$$

with a matching rule after exchanging the letters. A tree with $n$ leaves has height at most $n-1$, which explains the fuel in the Lean recursion.

## A small improvement

The word `aabba` has only the split `aa | bba`. Sorting gives `aaabb`, where the split `aa | abb` works alongside `aaab | b`. Each subproblem here has one parse of the required color.

An approach by adjacent interchanges would need care. Reflection preserves the answer, and a split crossing the exchanged pair can lose its only parse even as other splits gain. The question concerns the total at the sorted endpoint.

## Further reading

[The Nonassociativity of the Double Minus Operation](https://cs.uwaterloo.ca/journals/JIS/VOL20/Huang/huang3.pdf) characterizes the depth parity words that occur. This question compares their multiplicities.

[Lean statements and supporting proofs](../Parses/Blocks.lean) · [Reproduce the experiments](../experiments/parses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
