# Eleven rounds of uncertainty

**EE-393 · Public announcement logic**

> **A board lists possible cells (i,j) with 0 ≤ i,j < n. Three observers see i, j and i+j respectively. Each round, remove simultaneously every cell identified by at least one observer given the remaining board. For n ≥ 4 is the largest number of rounds until the board empties, among boards that do empty, exactly 4n−9?**

## What the observers hear

The board is public and a cell is secretly chosen. At the start of each round everyone simultaneously announces whether they can identify it. Follow the branch on which all three say no. A cell with a unique row, column or sum could not have produced those replies. The displayed update deletes exactly those cells.

The round that empties the board is the one in which someone must speak up. Thus an eleven-round board allows ten rounds of unanimous ignorance.

## A five-by-five example

```text
####.
.#.##
..#.#
#..##
.##.#
```

Read from the top left with indices starting at zero. The sums 0, 1 and 8 each occur once. Their three cells go first. Now column zero identifies $(3,0)$, which goes next. Then sum three identifies $(0,3)$. The elimination counts are

$$ 3,\ 1,\ 1,\ 1,\ 1,\ 1,\ 1,\ 1,\ 1,\ 2,\ 3. $$

## Why expect a linear bound?

There are $4n-1$ possible clues when row, column and sum are kept distinct. Regard a cell as a vector with one entry in each of those three groups, all three equal to one and the rest zero. The vectors of a clearing board are linearly independent. In a linear relation a singleton clue forces its cell's coefficient to vanish, and deletion repeats the argument.

Three independent equations constrain these vectors for $n\ge2$. The row and column totals each equal the sum-group total, and the weighted row and column indices add to the weighted sum index. Thus a clearing board has at most $4n-4$ cells. Explaining the five further rounds lost from this bound is the sharper issue. See also the [fastest boards](silence-fastest.md).

## Further reading

[Dynamic Epistemic Logic](https://plato.stanford.edu/entries/dynamic-epistemic/) discusses public announcements and puzzles about what others know.

[Lean statements and supporting proofs](../Silence/Longest.lean) · [Reproduce the experiments](../experiments/silence.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
