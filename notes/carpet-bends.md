# How many turns must a shortest route make?

**EE-263 · Discrete geometry**

> **In the 3^r by 3^r grid, indexed from zero, retain a cell if its two coordinates never both have digit 1 at the same ternary position. Move between retained cells sharing a side. For each pair of retained cells take the fewest changes of axis among shortest routes between them. Is the maximum over pairs exactly 2r−1 for every r ≥ 2?**

## A small zigzag

From $(0,1)$ to $(7,5)$ on the nine-by-nine grid, use the waypoints

$$(0,2),\ (6,2),\ (6,5).$$

The resulting 11 steps equal the Manhattan lower bound. A two-turn route of that length must have an axis used in one unbroken segment. Starting horizontally is blocked immediately at $(1,1)$. A vertical–horizontal–vertical route needs one clear crossing row between one and five. Row one is obstructed at $(1,1)$, while rows three through five hit the central hole. Crossing in row two leaves $(7,4)$ in the way.

## The search state

Order the cells by increasing distance from the starting cell. For each, separately keep the cheapest turn count for an arrival on each axis. Pass these values forward only along edges increasing distance by one. Retaining one arbitrary shortest route per vertex could discard a more useful arrival direction.

## Further reading

[Metric compactification of infinite Sierpiński carpet graphs](https://arxiv.org/abs/1501.03178) studies metric questions for related infinite graphs.

[Lean statements and supporting proofs](../Carpets/Turns.lean) · [Reproduce the experiments](../experiments/carpets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
