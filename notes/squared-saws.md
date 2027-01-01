# Charge the square of the cut

**EE-138 · Geometric optimization**

> **Cut the unit square into 2^d rectangles of equal area by full horizontal or vertical cuts of one current rectangle at a time. Each cut costs its length squared. Is the minimum total cost within a bounded additive error of d/√2 for all d?**

## A rectangle that reproduces its shape

Bisect the longer side of a rectangle of aspect ratio $\sqrt2$. The halves have the original shape after rotation. The squared length of the cut is the area divided by $\sqrt2$. Repeating on both children charges the same fraction of total area at each level. This gives the proposed slope, but starts from the wrong shape.

For a unit square the first cut costs one. Bisecting the other dimension in each child costs $1/4$ twice. This restores four smaller squares, giving cost $3/2$ per two levels.

## A recurrence

At each cut the two child rectangles must have areas proportional to the numbers of tiles they will contain. A binary tree with a cut direction at each internal node therefore determines the whole dissection. No coordinates have to be guessed.

Divide the optimum by the parent area and call the result $F(n,a)$ with $a$ the ratio of width to height. A horizontal cut assigning $j$ tiles to the first child offers

$$ a+\frac jn F(j,an/j)+\frac{n-j}n F(n-j,an/(n-j)). $$

Minimize over $1\le j<n$ and also allow $1/a$ in place of $a$. The script uses exact fractions. Lean defines the actual cost on a tree and checks the two-level square calculation.

## Further reading

[New results for the Mondrian art problem](https://arxiv.org/abs/2007.09639) studies integer dissections with noncongruent pieces and a small spread of areas. Here all pieces have the same area.

[Lean statements and supporting proofs](../Mosaics/Aspect.lean) · [Reproduce the experiments](../experiments/mosaics.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
