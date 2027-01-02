# What is the shell worth?

**EE-454 · Asymptotic geometry**

> **Inside an intact outer shell is an n by n by n array of cubes. Remove cells with no two sharing a face. Every remaining cell must reach the shell by face steps through remaining material. If Hₙ is the maximum number removed, does (5Hₙ−2n³)/n² converge to a strictly positive constant?**

## Charge one step toward safety

There are $3n^2(n-1)$ internal face contacts and $6n^2$ contacts with the shell. Removing $h$ isolated cells consumes exactly $6h$. Each of the $n^3-h$ surviving cells can nominate a different contact by stepping along a shortest path toward the shell. This gives the upper bound.

## A periodic family

Keep all odd cells. Also keep every site on a vertical column with $x+2y\equiv0\pmod5$. An odd cell off those columns either lies on the rim or has a horizontal neighbor on one of them. The five options of staying put or stepping one unit along either horizontal axis cover all residues.

The columns contain about one fifth of the even sites. One can sometimes trim the end of a column. If an endpoint was even, removing it still leaves the column attached at the opposite end. Other cells that needed that endpoint horizontally are already on the rim. The experiment chooses the best translate and parity. It supplies lower bounds only.

## Further reading

[High-dimensional holeyominoes](https://arxiv.org/abs/2104.04558) studies asymptotically many holes in connected unions of cubes. These questions fix a container or use periodic boundaries.

[Lean statements and supporting proofs](../Cavities/Surface.lean) · [Reproduce the experiments](../experiments/cavities.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
