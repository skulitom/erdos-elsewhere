# Which tree fails first?

**EE-432 · Extremal metric geometry**

> **For a tree with unit edges and path distance d, let p be the supremum of q in [1,2] for which ∑ᵢⱼ xᵢxⱼ d(i,j)^q ≤ 0 for all real vertex weights of sum zero. Among trees on n ≥ 4 vertices of maximum degree at most three, is p minimized by filling vertices in breadth-first order, giving the root three children and later vertices two each until the supply runs out?**

## A labeled candidate

Number the vertices from zero. Vertices 1, 2 and 3 attach to zero. Vertices 4 and 5 attach to 1, then 6 and 7 to 2, and so on. Thus the parent of $i\ge1$ is $\max(0,\lfloor(i-2)/2\rfloor)$.

The numerical minima at sizes 8 through 12 are 1.46470, 1.45244, 1.41909, 1.41032 and 1.38888. The last layer matters because a vertex with two unused child positions can be filled before its neighbors receive any children.

## Testing the inequality

Pick any root. For the other vertices use vectors with weight $+1$ at the vertex and $-1$ at its parent. These form a basis of the zero-sum space, as one can eliminate leaves first. The script applies a positive-definiteness test to the negative of the form on that basis and bisects in the exponent.

Every tree can be numbered with parents before children. The Lean predicate uses this numbering and counts the parent edge in the degree of a nonroot.

## Further reading

[On the supremal p-negative type of a finite metric space](https://arxiv.org/abs/1108.0451) gives spectral criteria for critical powers of finite spaces.

[Enhanced negative type for finite metric trees](https://arxiv.org/abs/0705.0411) studies the strict inequality at power one for trees.

[Lean statements and supporting proofs](../Powers/Level.lean) · [Reproduce the experiments](../experiments/powers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
