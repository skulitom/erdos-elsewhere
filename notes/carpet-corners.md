# The factor between scales

**EE-264 · Asymptotic enumeration**

> **In the 3^r by 3^r grid, indexed from zero, retain a cell if its two coordinates never both have digit 1 at the same ternary position. Move between retained cells sharing a side. Let A(r) count shortest routes from (0,0) to the diagonally opposite corner. Does A(r+1)/A(r)³ converge to a limit strictly between 4748 and 4749?**

## From a path count to one row of memory

The bottom and right outer edges supply a shortest route of Manhattan length, so every shortest route moves only in the two positive coordinate directions. A retained cell receives the sum of the counts immediately to its left and below. A missing cell receives zero. Updating one row in place gives exact integers without storing whole paths.

## The transient is large

| Arrival level $r$ | $A(r)/A(r-1)^3$ |
| --- | ---: |
| 2 | 12.5 |
| 3 | 33.47726 |
| 4 | 426.59150 |
| 5 | 2862.68520 |
| 6 | 4737.25610 |
| 7 | 4748.03182 |
| 8 | 4748.03184 |

At level eight the answer itself takes over seven thousand binary digits. The interval in the question was selected after observing these ratios. A proof of convergence would need to control how the distribution of entry and exit positions changes across the eight smaller carpets.

## Further reading

[The Sierpinski Carpet as a Final Coalgebra](https://arxiv.org/abs/2110.06404) explores the recursive structure of the carpet in metric spaces.

[Lean statements and supporting proofs](../Carpets/Corners.lean) · [Reproduce the experiments](../experiments/carpets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
