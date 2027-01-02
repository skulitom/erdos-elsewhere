# How cheaply can a picture be changed?

**EE-487 · Discrete isoperimetry**

> **On {0,…,n−1}² join sites differing by ±(1,0), ±(0,1) or ±(1,−1). For each of the four coordinate parity pairs separately, mark just that class negative and all other sites positive. Flip the signs on S, at least three steps from every side. Let L be the drop, summed over the four pictures, in the number of connected same-sign regions of either sign. For every nonempty S, must L be nonnegative with (L+2)² ≥ 32|S|?**

## Why a square?

A filled regular lattice hexagon of radius $r$ has $3r^2+3r+1$ sites. The rule in [EE-485](contour-strips.md) predicts a loss linear in $r$. A bound on changed area should therefore be at least quadratic in the available loss.

## Why 32?

Choose $m$ runs each of height $2m$, two columns apart, with each new run one step lower. The rule in [EE-486](contour-combs.md) predicts $L=8m-2$. This gives equality. Within the formula for equally high staggered runs, the excess over the proposed lower bound is precisely $4(h-2m)^2$.

The difficult part is to handle sets with no strip description at all. A proof based just on counting adjacent flipped pairs would miss that the separated runs interact through the unflipped columns.

## Further reading

[Patchworking real algebraic varieties](https://arxiv.org/abs/math/0611382) gives background on Viro patchworking. This question uses a finite sign model with a fixed triangular mesh.

[Lean statements and supporting proofs](../Contours/Bound.lean) · [Reproduce the experiments](../experiments/contours.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
