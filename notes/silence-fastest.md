# How fast can a full board clear?

**EE-394 · Reconstruction from public information**

> **A board lists possible cells (i,j) with 0 ≤ i,j < n. Three observers see i, j and i+j respectively. Each round, remove simultaneously every cell identified by at least one observer given the remaining board. For n ≥ 2 is the minimum number of rounds to empty a board of 4n−4 cells exactly 2 + ⌈log₂(n−1)⌉?**

## A board with a short conversation

```text
#####
...#.
..###
.####
#.#.#
```

There are as many cells here as in the [eleven-round example](silence-longest.md). The four rounds delete seven, three, three and three cells. The first count includes the four leftmost cells of the top row, whose sums identify them immediately.

## Construct a board backwards

Suppose some row, column and sum labels have been marked. Whenever a cell has exactly two marked labels it can be used to introduce the third. Choose one such cell for each new label and add these cells in parallel. Each has a unique new label in the enlarged board. Running the rounds forwards clears the board in at most the number of construction stages.

For the displayed example start with row 3, column 3 and sum 5. The cells $(2,3),(3,2),(3,3)$ introduce row 2, column 2 and sum 6. Subsequent stages introduce three, six and four labels. After four stages all nineteen are marked. The clearing order can be faster for individual cells than the reverse of the construction order.

Starting with three labels leaves $4n-4$ to introduce. Whenever the marked labels in each group form an interval, taking sums and differences can double the widths in one stage. Proving optimality would require handling arbitrary starting labels and arbitrary clearing orders.

## Further reading

[Dynamic Epistemic Logic](https://plato.stanford.edu/entries/dynamic-epistemic/) discusses public announcements and puzzles about what others know.

[Lean statements and supporting proofs](../Silence/Fastest.lean) · [Reproduce the experiments](../experiments/silence.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
