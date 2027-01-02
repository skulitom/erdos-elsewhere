# Three widths of a patch

**EE-485 · Lattice geometry**

> **On {0,…,n−1}² join sites differing by ±(1,0), ±(0,1) or ±(1,−1). For each of the four coordinate parity pairs separately, mark just that class negative and all other sites positive. Flip the signs on S, at least three steps from every side. Let L be the drop, summed over the four pictures, in the number of connected same-sign regions of either sign. Take S to be a translate of 0 ≤ x ≤ a, 0 ≤ y ≤ b, u ≤ x+y ≤ a+b−v, with integer a,b ≥ 1, 0 ≤ u,v ≤ min(a,b) and u+v < a+b. Is L = 2(2a+2b−u−v)+2?**

## From signs to curves

In each small triangle connect the midpoints of the two edges whose endpoints have opposite signs, when such edges exist. The segments fit together into contours. The boundary strip is unchanged, so changes in region count measure changes in the number of closed interior contours. The four background patterns are related by parity sign changes and global sign reversal, as in the reflected charts used in patchworking. No algebraic realization is required here.

## The three widths

The spans of $x,y,x+y$ are $a,b,a+b-u-v$. The formula is twice their sum plus two. A triangular patch $x+y\le a$ in the first quadrant gives $6a+2$. A regular lattice hexagon of radius $r$, with all three spans equal to $2r$, gives $12r+2$.

A degenerate strip behaves differently. A single row of three sites has loss eight, whereas feeding its spans to the same rule would give ten.

## Further reading

[Patchworking real algebraic varieties](https://arxiv.org/abs/math/0611382) gives background on Viro patchworking. This question uses a finite sign model with a fixed triangular mesh.

[Lean statements and supporting proofs](../Contours/Strips.lean) · [Reproduce the experiments](../experiments/contours.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
