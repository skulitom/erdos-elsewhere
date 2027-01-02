# Are the best traps opposite?

**EE-543 · Optimization of hitting times**

> **In the square {0,…,n−1}² a simple random walk starts uniformly and steps to each lattice neighbor with probability 1/4. Choose two distinct trap sites. Stop on first hitting either trap or leaving the square, counting time zero for a start on a trap. For every n ≥ 14, must every pair minimizing the mean stopping time have midpoint at the center of the square?**

## Half a step from the center

At side thirteen, an optimal pair is $(4,5),(7,7)$. Its midpoint is $(5.5,6)$. At side fifteen the pair $(5,6),(9,8)$ has the right midpoint but lies on neither symmetry axis nor diagonal of the square. Insisting on a particular direction would miss it.

## Testing a pair from a single inverse

Let $G=(4I-A)^{-1}$ for square adjacency $A$ and let $u=4G\mathbf 1$ be the vector of uncut lifetimes. For the pair $P$, take the two entries $u_P$ and the two by two principal submatrix $G_{PP}$. The drop in the **sum** of lifetimes is

$$\frac14 u_P^\top G_{PP}^{-1}u_P.$$

Indeed, subtract from $u$ the two columns of $G$ weighted by $G_{PP}^{-1}u_P$. The resulting vector vanishes at the traps and satisfies the old equations everywhere else. Symmetry of $G$ gives the formula after summation.

The experiment constructs an integer multiple of $G$, verifies its defining equation entry by entry and compares the drops by cross multiplication. The first trap can be moved to a fundamental triangle by a square symmetry. The second one ranges over every other site.

## Further reading

[Optimization of the Mean First Passage Time in Near-Disk and Elliptical Domains](https://arxiv.org/abs/2006.12722) considers small traps in continuous domains. The lattice square here also absorbs walks crossing its boundary.

[Lean statements and supporting proofs](../Torsion/Traps.lean) · [Reproduce the experiments](../experiments/torsion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
