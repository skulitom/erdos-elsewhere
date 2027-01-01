# The most expensive tile

**EE-140 · Minimax geometry**

> **Cut the unit square into n equal-area rectangles by full axis-parallel cuts of individual rectangles. Charge each final tile the full length of every cut made on an ancestor of that tile. Is there an absolute c > 0 such that every n admits a plan charging each tile at most 3 − c/√n?**

## The cost follows one child

At each cut the two child rectangles must have areas proportional to the numbers of tiles they will contain. A binary tree with a cut direction at each internal node therefore determines the whole dissection. No coordinates have to be guessed.

A cut of length $x$ costs $x$ to every descendant. The largest bill below the cut is therefore $x$ plus the larger of the two child optima. The script uses this recurrence, trying every integer split and both orientations.

| Tiles | 4 | 5 | 8 | 9 | 16 | 17 |
| --- | --- | --- | --- | --- | --- | --- |
| Best worst bill | 3/2 | 11/5 | 2 | 113/45 | 9/4 | 2081/765 |

Adding one tile to a power of two can make many earlier choices of cuts less attractive.

## Where three comes from

Bisect the square and then bisect both halves across the other dimension. Every quarter inherits a bill of $1+1/2$. Repeating inside the quarters halves all subsequent lengths. For $4^j$ tiles the geometric sum is $3(1-2^{-j})$.

Lean proves the scaling rule for any fixed tree. It then verifies the exact recurrence for placing the same tree inside the four quarters.

## Further reading

[New results for the Mondrian art problem](https://arxiv.org/abs/2007.09639) studies integer dissections with noncongruent pieces and a small spread of areas. Here all pieces have the same area.

[Lean statements and supporting proofs](../Mosaics/Strips.lean) · [Reproduce the experiments](../experiments/mosaics.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
