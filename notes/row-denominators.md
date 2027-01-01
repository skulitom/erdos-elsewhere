# A common ruler for the rows

**EE-139 · Arithmetic geometry**

> **Cut a unit square into rows, subdividing each row into equal-width rectangles. All n rectangles have equal area and aspect ratio at most two. For every n ≥ 4 can this be done with every vertical cut at a multiple of 1/K for a positive integer K ≤ C√n log₂ n, with an absolute C?**

## Rows as a sum

A row of $r$ tiles has width $1/r$ per tile and height $r/n$. Its aspect bound is equivalent to

$$ n\le 2r^2,\qquad r^2\le 2n. $$

The measurement requirement means $r$ divides $K$. Thus one must write $n$ as a sum of admissible divisors of $K$, allowing repetitions. For example $1009=25\cdot30+5\cdot35+2\cdot42$, and all three row counts divide 210.

## A fallback choice

Write $m=\lfloor\sqrt n\rfloor$. Use $m$ rows if $n\le m(m+1)$ and $m+1$ rows otherwise. In either case take row counts $m$ or $m+1$ summing to $n$. Both sizes satisfy the aspect bound for $m\ge 3$. For $m=2$, use two rows of two at $n=4$ and the same rule at $5\le n\le 8$. This gives $K\le m(m+1)$.

The experiment tries denominators in increasing order and uses a bit for each attainable sum. Lean uses $n\le 2^d$ and asks for $K^2\le Cnd^2$ for every such $d$, an equivalent form with an adjustable constant.

## Further reading

[New results for the Mondrian art problem](https://arxiv.org/abs/2007.09639) studies integer dissections with noncongruent pieces and a small spread of areas. Here all pieces have the same area.

[Lean statements and supporting proofs](../Mosaics/Coordinates.lean) · [Reproduce the experiments](../experiments/mosaics.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
