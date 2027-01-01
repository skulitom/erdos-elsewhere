# How much choice remains after cutting?

**EE-361 · Enumerative fair division**

> **A line has four beads of each of k colors. A fair assignment gives each of two people two beads of every color and changes owner at most k times along the line. Count assignments up to interchanging the people. For k ≥ 4 are there always at most 4^(k−1) fair assignments?**

## A cut is a change of owner

Without a cut limit there are $6^k/2$ assignments up to exchange, since each color offers six ways to choose two beads for one person. With the limit, AABBAABB has the following four choices starting with zero.

```text
00001111
01111000
00111100
00011110
```

ABCABACBCABC has 17, one more than $4^2$. This is why the question starts at four colors. At four, ABCADBCADCBDACBD gives 62 against a proposed ceiling of 64.

## Exhaustion and examples

The search fixes the color of the first uncolored position and chooses its three partners. This enumerates color partitions without renamings. At four colors there are $16!/(4!^4\,4!)=2627625$ such partitions. For each set of four positions, a bit mask records which balanced ownership patterns put exactly two ones there. Intersecting one mask per color gives the answer.

For five to seven colors the experiment checks particular words, with no claim that they maximize the count.

## Further reading

[Random necklaces require fewer cuts](https://arxiv.org/abs/2112.14488) discusses fair division of open necklaces with few cuts.

[Lean statements and supporting proofs](../Strands/Choices.lean) · [Reproduce the experiments](../experiments/strands.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
