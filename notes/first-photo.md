# The first photograph

**EE-055 · Inverse growth problems**

> **On a 2m by 2m board, m ≥ 2, place one light in each row and column. Every tick, all dark cells with at least two lit edge neighbors turn on permanently. Consider only placements that eventually fill the board. Is every photograph taken after exactly one tick consistent with at most 3·2^(m−2) starting placements?**

## Three ways to get the same picture

At side four use the upper left and lower right two-by-two blocks. Choose one diagonal in each. In three of the four choices, exactly the two whole blocks are lit after a tick. The exceptional choice has both diagonals running northwest to southeast. The seeds nearest the contact point then turn on two extra cells.

## Hide almost all the choices

Group rows and columns into consecutive pairs. Specify the occupied blocks by giving their column indices in row order. List the even indices in increasing order, then the odd ones in decreasing order. For example, for six blocks use

`0, 2, 4, 5, 3, 1`.

Exactly one pair of consecutive block rows has consecutive column indices. Only those two blocks can interact at the first tick, since seeds in any other pair of blocks are more than two edge steps apart. Each block is seeded with either diagonal. Exclude the choice at the special pair that seeds both nearest corners. The other three choices and every choice outside the pair give the same photograph.

To see that the board eventually fills, peel away the block of smallest remaining column index. It always lies in the first or last remaining block row. In reverse order, each peeled block touches a corner of the square filled so far. Two squares touching at a corner fill their bounding square, by sweeping the two missing rectangles outward from that contact.

## Verification

The experiment groups the fillable permutations by first image. The [rook clock](rook-clock.md) explains why recursive diagonal concatenation generates exactly those permutations. Lean states the conjectured upper bound on every photograph and checks the three small starts directly.

## Further reading

[Minimal percolating sets in bootstrap percolation](https://arxiv.org/abs/math/0702370) studies generating sets for the two-neighbor rule. Here we group minimum-size permutation starts by their first image.

[Lean statements and supporting proofs](../Glow/Snapshot.lean) · [Reproduce the experiments](../experiments/glow.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
