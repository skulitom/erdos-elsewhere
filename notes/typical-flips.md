# The most common score

**EE-087 · Enumerative combinatorics**

> **For a domino tiling of a 2n by 2n square, score one for each 2 by 2 subboard covered by two whole dominoes, allowing overlaps between scored subboards. For n ≥ 3, is n² the unique most frequent score among all tilings?**

## A peak at an integer

A horizontal domino pair scores when the two dominoes are stacked with their left ends in the same column. A vertical pair scores when the two top ends are in the same row and adjacent columns. A domino may participate more than once.

At side four the frequencies at scores 1 through 6 are

$$ 2,\ 0,\ 14,\ 6,\ 12,\ 2. $$

At side six, scores 7 through 11 have frequencies

$$ 906,\ 1194,\ 1476,\ 1118,\ 842. $$

The question concerns the location of the highest coefficient, independently of any other local maxima or missing scores.

## One row at a time

After each row store the horizontal left ends in that row and the vertical dominoes continuing to the next. When adding the next row charge for matching horizontal left ends between rows and neighboring vertical starts within the new row. Each pair is counted just once.

Attach a polynomial in $z$ to each state, with $z^j$ recording score $j$. A transition with $k$ new pairs multiplies it by $z^k$. The script packs all coefficients into one integer using base $2^{4n^2+1}$. There can be no carry. A partial tiling is determined by its orientation array together with its fixed outgoing state. In each horizontal run the leftmost cell starts a pair, and in each vertical run pairing from the top is forced. There are at most $2^{4n^2}$ orientation arrays, even for the full board.

## Further reading

[Distances in domino flip graphs](https://arxiv.org/abs/1608.07072) gives background on the flip graph. The score here is the degree of one vertex of that graph.

[Lean statements and supporting proofs](../Tiles/Mode.lean) · [Reproduce the experiments](../experiments/tiles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
