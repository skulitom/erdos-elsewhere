# Three rows of dominoes

**EE-046 · Game saturation**

> **Players alternate placing a horizontal or vertical domino on two empty neighboring cells of a 3 by n board, n ≥ 1. They stop when no move remains. Max wants as many dominoes as possible and Min as few as possible. Under optimal play, is the total always ⌊(4n+1)/3⌋, whichever player starts?**

## The two-row warmup

If the board consists of full columns, a horizontal domino can be answered by a parallel one immediately above or below it. After a vertical move, play vertically in any remaining full column. If Max opens, begin with a vertical move. This keeps the remaining board a union of full columns after each Max move and always fills it.

With three rows a horizontal domino across the middle row leaves two possible parallel replies and neither restores a set of full columns.

## A coarse bound and a conjectured rhythm

Fix a maximum packing with $\lfloor 3n/2\rfloor$ dominoes, for example by pairing successive cells of a serpentine traversal. At the end of play every fixed domino meets a played domino, or a move would remain. A played domino meets at most two fixed ones. This proves the stronger elementary lower bound $\lceil\lfloor 3n/2\rfloor/2\rceil$.

The conjecture predicts that adding three columns always adds exactly four moves and that the starting advantage vanishes. Data for the two starters agree through ten columns.

## Keeping the turn when a board splits

The solver removes isolated cells and stores the connected components up to reflection and translation. A state consists of the **whole list** of components. A player can choose which component to visit on each turn. Optimizing the components as separate games and adding the results would lose this choice.

The Lean recurrence labels cells down each column. The fuel is the maximum possible number of remaining dominoes at the start. Supporting results check the boundary between columns, the empty board and both starting orders at width two.

## Further reading

[Game matching number of graphs](https://arxiv.org/abs/1208.0085) introduces this competition on a general graph and proves that changing the starting player changes the value by at most one.

[Lean statements and supporting proofs](../Moves/Tiles.lean) · [Reproduce the experiments](../experiments/moves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
