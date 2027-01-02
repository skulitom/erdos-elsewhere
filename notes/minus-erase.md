# Which minus signs must stay?

**EE-539 · Extremal matrix theory**

> **In an n by n matrix with entries 0, 1 and −1, the nonzero entries of each row and column alternate, beginning and ending with 1. Retain only the set S of negative cells. Say a mark x in S is erasable if another such matrix has negative set exactly S without x. If b marks are erasable and t > 0 are not, must b ≥ 2 and 8t ≤ (b−2)²+4?**

## Four corners can force a center

On a seven by seven board, mark the center and its four diagonal neighbors. The top and bottom pairs of minuses each force a plus between them. These pluses lie in the same column, two steps apart, so the middle minus must stay.

The obstruction can spread farther. In zero-based coordinates the set

$$\{(2,2),(2,5),(3,3),(4,2),(4,5)\}$$

has 96 completions on an eight by eight board. Erasing $(3,3)$ leaves none. Indeed, each marked row would need a plus in column 3 or 4 between its two minuses. Each marked column would need a plus in row 3, which would then contain two pluses and no minus.

## Measure the boundary

On a board of side $4h+3$, center a square of side $2h+1$ and mark cells with even coordinate sum in that square. Every interior mark is forced by its four diagonal neighbors. The first six examples admit every single boundary deletion. This gives

$$b=4h,\qquad t=2h^2-2h+1,\qquad 8t=(b-2)^2+4.$$

For the independent check, split every row and column at its minuses into open gaps, including the two ends. Each gap needs one plus. A cell shared by a horizontal and a vertical gap gives an edge between them. A perfect matching places exactly the required pluses. The experiment checks the actual signs after every successful matching. The puzzle is to extract a boundary inequality even when the obstructions are global.

## Further reading

[Patterns of Alternating Sign Matrices](https://arxiv.org/abs/1104.4075) studies the whole nonzero pattern. Here only the negative part is retained.

[Completions of Alternating Sign Matrices](https://doi.org/10.1007/s00373-014-1409-1) gives background on completing prescribed negative entries.

[Lean statements and supporting proofs](../Minuses/Erase.lean) · [Reproduce the experiments](../experiments/minuses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
