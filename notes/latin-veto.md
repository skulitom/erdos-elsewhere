# Where to put the marks

**EE-069 · Matching theory**

> **An n by n Latin square uses 0 through n−1 once per row and column. A matching selects one cell per row and column. It is stable if no entry is smaller than the selection in its row and larger than the selection in its column. Can one mark one cell of each number so that every stable matching contains a mark, with at most three marks in any row or column?**

## A board that needs three

Rows prefer smaller numbers, columns larger ones. A mark simply records a pair. The set of stable matchings is computed on the original board and never changes.

```text
0 1 2 3 4 5
1 0 3 2 5 4
2 5 4 1 0 3
3 4 5 0 1 2
4 3 0 5 2 1
5 2 1 4 3 0
```

Mark columns $0,1,2$ in row zero and columns $2,4,5$ in row one, indexing from zero. All six numbers occur. These marks meet each of the 48 stable matchings. If every row and column has capacity two, the experiment finds no solution.

## Why one mark per number?

Selecting all copies of a single number $r$ is stable. A blocking cell would have to lie strictly between $r$ and itself. These $n$ matchings are disjoint, so any solution with $n$ marks must touch each one exactly once.

The script orders the marks by their numbers. At a node it keeps only the stable matchings still unmarked, tries all positions of the next number and rejects any overloaded line. Relabeling rows and columns preserves the question. Sorting the first row and first column therefore suffices for exhaustive testing. Relabeling the *numbers* could change stability.

## Further reading

[The Stable Marriage Problem and Sudoku](https://www.tandfonline.com/doi/full/10.1080/07468342.2023.2261183) studies the ranking model behind these boards. Here the marks are chosen after the preferences are fixed.

[Lean statements and supporting proofs](../Partners/Veto.lean) · [Reproduce the experiments](../experiments/partners.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
