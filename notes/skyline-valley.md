# Does one valley see the most?

**EE-533 · Terrain visibility**

> **Place the heights 0 to n−1 in some order at equally spaced sites, n ≥ 2. A pair of sites sees one another when the segment joining them passes strictly above every intermediate height. Can a maximum number of visible pairs always be achieved with the heights decreasing down to zero and then increasing?**

## A valley with uneven sides

At nine sites use $7,5,3,2,1,0,4,6,8$. This gives 29 of the 36 possible pairs. A much more symmetrical valley $8,6,4,2,0,1,3,5,7$ loses many lines of sight to collinearity. A point exactly on the joining segment counts as an obstruction.

To enumerate valleys, assign every positive height to one side of zero and then sort the two sides. By reflection we may put the highest point on the right.

## Ruling out better orders

Append the heights one by one. From each old site keep the largest slope to any later point placed so far. An appended point is visible precisely when it sets a strict record. Count the pairs that have already failed.

The experiment strengthens this bound with unavoidable future failures. From an old site, a nonnegative record slope sets the lowest barrier at the very next free position. A negative slope sets the lowest barrier at the last free position. Every unused height at or below even that lowest barrier gives another unavoidable failure. Stop exploring a prefix when it cannot beat the best valley.

## Further reading

[From time series to complex networks: the visibility graph](https://arxiv.org/abs/0810.0920) describes the visibility construction. Here the sampling sites and set of heights are fixed, while their order can vary.

[Lean statements and supporting proofs](../Skyline/Valley.lean) · [Reproduce the experiments](../experiments/skyline.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
