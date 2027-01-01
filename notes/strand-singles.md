# A budget for loose beads

**EE-363 · Combinatorial optimization**

> **A line has four beads of each of k colors. A fair assignment gives each of two people two beads of every color and changes owner at most k times along the line. For each k ≥ 1, is there a fair assignment with at most ⌈k/2⌉ maximal runs of length one, including any such runs at the two ends?**

## Isolated endpoints

AAABCBBABCCC has just one fair allocation up to exchange. Its owners are 011111000001, leaving a single bead at each end. The five-color word EEBAEDDCCCAAADDCEBBB has five choices starting with zero, but each has at least three singleton pieces.

A simple universal ceiling is $k-1$. There are at most $k+1$ pieces. Each person has $2k$ beads, so each must have at least one nonsingleton piece. Indeed, if all of one person's pieces were singletons, those alone and one piece for the other person would require at least $2k+1$ pieces.

## A local approach

An isolated interior bead between pieces of the opposite owner costs two changes. Moving its ownership to a bead of the same color preserves fairness by color if the two owners are swapped. The difficulty is avoiding new isolated pieces elsewhere. The [longest-piece objective](strand-length.md) can make different moves attractive.

## Further reading

[Random necklaces require fewer cuts](https://arxiv.org/abs/2112.14488) discusses fair division of open necklaces with few cuts.

[Lean statements and supporting proofs](../Strands/Singles.lean) · [Reproduce the experiments](../experiments/strands.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
