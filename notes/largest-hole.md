# Does one hole explain every detour?

**EE-261 · Fractal metric geometry**

> **In the 3^r by 3^r grid, indexed from zero, retain a cell if its two coordinates never both have digit 1 at the same ternary position. Move between retained cells sharing a side. For any two retained cells, is their shortest distance the maximum of their Manhattan distance and the distances obtained by deleting just one of the square holes at a time from the full grid?**

## Price one hole at a time

For a hole occupying columns $x,\ldots,x+s-1$ and rows $y,\ldots,y+s-1$, suppose the endpoints lie strictly to its left and right. Write $c,d$ for their smaller and larger row coordinates. If both lie in the blocked row range, pay an extra

$$2\min(c-y+1,\ y+s-d)$$

steps to reach a clear row and come back. Otherwise no extra steps are needed for this horizontal obstruction. Interchange the axes to test a vertical obstruction.

## Why a maximum might suffice

At level two the cells $(2,4)$ and $(6,4)$ are four columns apart. A shortest route can reach row two, cross and descend again for a total of eight steps. The central hole already forces this. In larger examples the rows occupied by any two holes are either disjoint or nested, and the same holds for columns. Can the detour around the most expensive obstruction be chosen to accommodate all the others?

## Further reading

[Metric compactification of infinite Sierpiński carpet graphs](https://arxiv.org/abs/1501.03178) studies metric questions for related infinite graphs.

[Lean statements and supporting proofs](../Carpets/Detour.lean) · [Reproduce the experiments](../experiments/carpets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
