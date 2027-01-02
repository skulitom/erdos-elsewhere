# The seven-residue test

**EE-548 · Probabilistic formal languages**

> **In an ordered full binary tree, record leaf depths from left to right modulo three as a, b, c for 0, 1, 2, starting with root depth zero. Give the letters weights 1, 4, 2 respectively. Is there a real 0 < r < 3 such that for every sufficiently large n at most rⁿ words of length n have weight sum 1 modulo 7 yet occur for no tree?**

## Why seven?

Expanding a leaf replaces a by bb, b by cc or c by aa. Two copies of the next weight give the old weight modulo seven. Starting from a, every expansion preserves residue one.

A converse is harder. At length thirteen, 227,747 words pass the weight test and 108,217 of them actually occur. Even in the long run there are simple obstructions. A word with no adjacent equal letters cannot have the sibling leaves required in a nontrivial tree.

## Test intervals, then the whole word

For each color, record which substrings can be rooted at that color. Two neighboring substrings rooted at the same color can be combined to make a substring rooted at its predecessor. The experiment tests for an available split by intersecting the possible end positions of the left interval with the possible starts of the right.

At lengths 24, 96 and 256, a seeded sample of 320 weight-eligible words per length gave 167, 288 and 320 parses in the sense of **words with at least one tree**. These samples leave open both the rate of decay and the possibility of rare, large families of failures.

## Further reading

[The Nonassociativity of the Double Minus Operation](https://cs.uwaterloo.ca/journals/JIS/VOL20/Huang/huang3.pdf) gives a characterization for the related two-color depth record. The question uses three colors.

[Lean statements and supporting proofs](../Parses/Thirds.lean) · [Reproduce the experiments](../experiments/parses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
