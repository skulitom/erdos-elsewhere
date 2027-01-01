# Avoiding a long piece

**EE-362 · Geometric fair division**

> **A line has four beads of each of k colors. A fair assignment gives each of two people two beads of every color and changes owner at most k times along the line. For every k ≥ 1, can one choose a fair assignment in which each maximal run of one owner has at most ⌊3k/2⌋+1 beads?**

## A long middle

On AAAABCBBBCCC the only fair choice starting with zero is 001111100001. Its pieces have lengths $2,5,4,1$. A run of five accounts for five of one person's six beads.

The four-color word AAABBCDCABCBDDDC has [twelve choices](strand-choices.md) up to exchange, but a search of all twelve finds no way below seven. One solution is

```text
AAABBCDCABCBDDDC
0111110000000111
```

The zero owner gets an isolated bead and a block of seven. That is nearly all of this person's share in one block.

## A simultaneous constraint

For five colors AAAEBDDCCCBBBDADCEEE forces a run of eight. Balancing each color separately does not determine the spatial arrangement. A long block that would be easy to break using more cuts may be unavoidable at the exact budget.

## Further reading

[Random necklaces require fewer cuts](https://arxiv.org/abs/2112.14488) discusses fair division of open necklaces with few cuts.

[Lean statements and supporting proofs](../Strands/Length.lean) · [Reproduce the experiments](../experiments/strands.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
