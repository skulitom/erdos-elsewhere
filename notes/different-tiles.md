# How many shapes fit?

**EE-137 · Geometric dissections**

> **Divide a square into n equal-area rectangles by successively cutting one current rectangle all the way across parallel to a side. Each final rectangle must have aspect ratio at most two. Counting shapes up to rotation, can we achieve at least (2/5 − ε)n distinct shapes for every ε > 0 and arbitrarily large n?**

## Why every shape repeats

Scale so the final tiles have unit area. Each side lies in $[1/\sqrt2,\sqrt2]$. Consider a tile at the moment it is detached. Its sibling region has one full side of the same length $x$ as the new tile. Suppose the common dimension is horizontal.

Until a vertical cut occurs in that sibling, horizontal cuts preserve the width $x$. Any finished tile of that width is congruent to the original. A vertical cut requires room for two widths of at least $1/\sqrt2$ each, forcing $x=\sqrt2$. The new widths are both $1/\sqrt2$, and every tile within them is again congruent to the original. The argument with directions exchanged is identical.

## An exact search

At each cut the two child rectangles must have areas proportional to the numbers of tiles they will contain. A binary tree with a cut direction at each internal node therefore determines the whole dissection. No coordinates have to be guessed.

For a rectangle of area $r$ store its squared width $q$. Its squared height is $r^2/q$. Both are rational throughout the search, and for a unit tile the larger squared dimension is exactly the aspect ratio. At each subproblem discard sets of achievable shapes contained in other achievable sets. Combining with a sibling only takes unions, so this cannot lower the best possible count.

A row of two above a row of three gives two shapes for $n=5$, with ratios $5/4$ and $9/5$. Repeating this layout in many smaller squares repeats the same shapes and loses the fraction.

## Further reading

[New results for the Mondrian art problem](https://arxiv.org/abs/2007.09639) studies integer dissections with noncongruent pieces and a small spread of areas. Here all pieces have the same area.

[Lean statements and supporting proofs](../Mosaics/Shapes.lean) · [Reproduce the experiments](../experiments/mosaics.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
