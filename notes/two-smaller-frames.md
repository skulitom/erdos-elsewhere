# Two smaller frames

**EE-291 · Geometric discrepancy**

> **Call a list of planar unit vectors (xᵢ,yᵢ) tight if the sums of xᵢ² and yᵢ² are equal and the sum of xᵢyᵢ is zero. Let A be the sum of absolute determinants over all unordered pairs of positions. Given a tight list of length 2m with m ≥ 2, can it be partitioned into two lists of length m, each having area at least (m+1−√2)A/(4m) by the same rule?**

## Why expect a quarter?

In a uniform split any given pair lies in the first half with probability $(m-1)/(4m-2)$. This gives the right scale but controls only an average. The proposed loss below a quarter is $(\sqrt2-1)/(4m)$. The constant comes from comparing the least and greatest possible row sums of absolute determinants. Each lies between $m$ and $\sqrt2 m$, using the row sum of squares from [EE-290](odd-frame-area.md) and Cauchy–Schwarz. Turning this observation into a simultaneous guarantee is the challenge.

## A test with three directions

For a tight list on three lines the pairwise areas are fixed by their multiplicities. Enumerate the possible counts going to the first half and compare the two resulting areas. The experiment also tests the family $3,m-2,m-1$ out to $m=3000$. There, with $r$ the best smaller area divided by the original area, $m(1-4r)$ is approximately $0.39349$.

For a simple example, take three copies of each coordinate axis. Both halves can have area two out of nine, but a split into the two axis classes would give area zero on each side.

## Further reading

[Tight Frames and Related Geometric Problems](https://arxiv.org/abs/1804.10055) relates volume questions for projections and sections of polytopes to tight frames.

[Lean statements and supporting proofs](../Frames/Halves.lean) · [Reproduce the experiments](../experiments/frames.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
