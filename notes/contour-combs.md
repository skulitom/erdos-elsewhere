# Stagger the teeth

**EE-486 · Combinatorial topology**

> **On {0,…,n−1}² join sites differing by ±(1,0), ±(0,1) or ±(1,−1). For each of the four coordinate parity pairs separately, mark just that class negative and all other sites positive. Flip the signs on S, at least three steps from every side. Let L be the drop, summed over the four pictures, in the number of connected same-sign regions of either sign. Put one nonempty vertical run of hᵢ sites starting at height yᵢ on each column x₀+2i for i = 0,…,m−1. Set Iᵢ = {yᵢ+i,…,yᵢ+i+hᵢ−1}. Is L equal to Σᵢ (2hᵢ+2) minus 2 Σᵢ max(0, |Iᵢ ∩ Iᵢ₊₁|−1) over adjacent runs?**

## Even empty columns matter

The flipped sites of different runs are never adjacent. Yet the same background components can touch both runs. A descending sequence of starting heights $y_i=c-i$ makes the translated intervals coincide when the lengths agree.

For runs of equal height $h$ staggered in this way, the proposed loss is

$$m(2h+2)-2(m-1)(h-1)=2h+4m-2.$$

At $h=2m$ this gives $2m^2$ changed sites for loss $8m-2$, the examples behind [EE-487](contour-bound.md).

## Why intervals?

Arbitrary sets of heights can make a loop of interacting runs around an untouched island. Requiring each occupied column to be contiguous removes that possibility within a column. The conjecture is that there is then no further correction spanning several gaps.

## Further reading

[Patchworking real algebraic varieties](https://arxiv.org/abs/math/0611382) gives background on Viro patchworking. This question uses a finite sign model with a fixed triangular mesh.

[Lean statements and supporting proofs](../Contours/Combs.lean) · [Reproduce the experiments](../experiments/contours.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
