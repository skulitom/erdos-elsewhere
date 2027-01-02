# One long gap or two short ones?

**EE-410 · Robust optimization**

> **Split a quarter turn into 5m nonnegative gaps summing to 1. An adversary removes any 2m−1 internal boundaries. Add the angles in each surviving block and multiply C(x) = cos²(πx/2) over its block angles. Does the best guaranteed product tend to C(a)², where 1/5 < a < 1/3 and C(a)² = C((1−a)/2)?**

## Two ways to spend the same budget

Write $t=(1-a)/2$ and $b=t-a$. Make five zones of $m$ gaps each, with total angles

$$ a,\ b,\ a,\ b,\ a. $$

Use constant spacing within a zone. The adversary can swallow two neighboring zones in one burst of $2m-1$ removals. Alternatively it can swallow each of two large zones separately with one removal to spare. Ignoring the vanishing cost of the many individual tiny turns gives $C(t)$ and $C(a)^2$. The proposed $a\approx0.264087$ equalizes them.

## A test for any competing arrangement

Group the competitor's gaps into five zones of the same lengths. If every neighboring pair has total at most $t$, each odd zone has mass at least $1-2t$. Indeed deleting any odd zone from the **list of five masses** leaves two adjacent pairs in the original list. Two odd zones then make attractive separate targets.

The opposite direction needs uniform control over *all* divisions of the budget. The script finds the worst attack for the displayed profile by an exact search over block boundaries with floating point weights.

## Further reading

[Classical and Quantum Analysis of Light Transmission Through Polarizing Filters](https://arxiv.org/abs/2409.16520) discusses transmission through sequences of polarizers.

[Lean statements and supporting proofs](../Polarizers/Strays.lean) · [Reproduce the experiments](../experiments/polarizers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
