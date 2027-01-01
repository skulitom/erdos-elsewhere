# One swap undoes half the work

**EE-364 · Reallocation**

> **A line has four beads of each of k colors. A fair assignment gives each of two people two beads of every color and changes owner at most k times along the line. For every k ≥ 2, is there a fair assignment and an interchange of adjacent different colors such that a fair assignment still exists but every new one changes the owners of at least 2k positions?**

## The two-color obstruction

Start with AABABBAB and owners 00011110. Swap beads three and four, numbering from one. The result is AAABBBAB. Up to interchanging the two people, the only allowed assignment afterward is 01111000. Compare the columns.

```text
AABABBAB    00011110
AAABBBAB    01111000
```

Owners differ at positions 2, 3, 6 and 7. Complementing the new assignment merely exchanges these four disagreements with the other four positions.

## Beyond two colors

At four colors take AAAABBBBCCDDCDDC with owners 0110001111110000. Swap positions 12 and 13. The new solution starting with zero is 0011110001111000. There are eight disagreements. The construction task is to preserve this fraction while each additional color also increases the cut budget.

## Further reading

[Random necklaces require fewer cuts](https://arxiv.org/abs/2112.14488) discusses fair division of open necklaces with few cuts.

[Lean statements and supporting proofs](../Strands/Repair.lean) · [Reproduce the experiments](../experiments/strands.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
