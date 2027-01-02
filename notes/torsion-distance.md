# The spacing between two traps

**EE-544 · Asymptotic potential theory**

> **A simple random walk starts uniformly in an n by n lattice square and moves to each of its four neighbors with probability 1/4. Stop on exit or on reaching either of two distinct trap sites, including at time zero. Let d be the Euclidean separation of any pair minimizing mean stopping time and let M be the largest expected exit time over starts without traps. Does M/d² − log n − (log log n)/2 converge to a finite constant as n grows, uniformly over optimal pairs, with natural logs?**

## A scale between one and the side length

Two traps near the center benefit from long uncut lifetimes. Too close together, they intercept many of the same walks. [EE-543](torsion-opposite.md) gives an exact two-site formula. Here is a heuristic for what it might select.

Measure distance in units of the side. Imagine opposite traps at radius $r=d/(2n)$ and put $m=M/n^2$. The Poisson equation and square symmetry suggest a local lifetime profile $m-r^2$ to second order. In two dimensions the self-interaction is logarithmic in $n$ and the interaction of separated traps logarithmic in $1/r$. Ignoring constants in the denominator gives the model score

$$\frac{(m-r^2)^2}{L},\qquad L=\log n+\log(1/r).$$

An interior stationary point with nonzero numerator satisfies $m-r^2=4r^2L$. Thus $M/d^2=L+1/4$ in this model. Substituting $r$ of order $1/\sqrt{\log n}$ suggests the half log-log correction.

## What the model leaves out

Fourth-order dependence on direction, the regular part of the Green function and lattice rounding all need control before inferring a constant. The finite data are far from decisive. At sides 30 to 33 the residuals for the selected optimizers are approximately $1.11,1.75,1.43,0.61$. The proposed limit is deliberately independent of any exact symmetry claim.

## Further reading

[Random Walk, A Modern Introduction](https://www.math.uchicago.edu/~lawler/srwbook.pdf) discusses Green functions and planar potential kernels in Chapter 4.

[Global Optimization of the Mean First Passage Time for Narrow Capture Problems in Elliptic Domains](https://arxiv.org/abs/2101.08368) gives a continuous setting for trap optimization.

[Lean statements and supporting proofs](../Torsion/Scale.lean) · [Reproduce the experiments](../experiments/torsion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
