# The shapes that cannot budge

**EE-417 · Discrete geometry**

> **Give a diagonal of a convex n-gon cost equal to the number of sides in the shorter boundary arc between its endpoints. Sum over the diagonals of a triangulation. For n ≥ 4 is there a triangulation whose cost strictly increases under every single diagonal flip exactly when n = 3·2ᵏ for some integer k ≥ 1?**

## Start from the middle

With six vertices join the alternate vertices. The inner triangle costs $2+2+2$. Replacing any of these diagonals by the other diagonal of its quadrilateral costs one extra unit.

Double the number of sides, preserving every old diagonal on the even vertices, and add an ear at every odd vertex. The old flips double in cost difference. New diagonals only span two sides. This gives a concrete family to test.

## A local inequality

Around a quadrilateral let the four intervening boundary arcs have lengths $p,q,r,s$. If the present diagonal has span $p+q$ with $p+q\le r+s$, the alternative has span $\min(q+r,p+s)$. A strict increase requires $r>p$ and $s>q$. Try rooting the dual tree at a triangle with no outside component larger than half the boundary. How asymmetric could two subtrees below it be?

## Further reading

[Triangulations and mesh generation](https://www.csun.edu/~ctoth/Handbook/chap29.pdf) surveys triangulations and local changes.

[Flip Graphs of Degree-Bounded (Pseudo-)Triangulations](https://arxiv.org/abs/0903.2184) studies flip connectivity with constraints on vertex degrees.

[Lean statements and supporting proofs](../Flips/Strict.lean) · [Reproduce the experiments](../experiments/flips.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
