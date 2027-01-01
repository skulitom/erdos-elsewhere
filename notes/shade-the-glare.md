# Shade the brightest lamp

**EE-206 · Minimax potentials**

> **Place n ≥ 2 lamps at unit vectors p in the plane. A unit observer z records the sum of 3/(5−4p·z) after subtracting the brightest term. Must some observer record at least n(2^n−1)/(2^n+1) − 3/(5−4cos(π/n))?**

## Move the observer to a gap

In [EE-205](two-pairs-of-lamps.md) we wanted enough light everywhere. Now an observer can shade one lamp, and we want to keep glare low everywhere. A point with two equal brightest lamps can block only one of them.

For a regular $n$-gon the total at angle $\theta$ from a lamp is

$$n\frac{1-r^{2n}}{1-2r^n\cos(n\theta)+r^{2n}},\qquad r=1/2.$$

Indeed, summing $1+2\sum_{k\ge1}r^k\cos(k\theta)$ over the rotations kills every frequency except multiples of $n$. At a midpoint $\theta=\pi/n$, subtracting one nearest lamp gives the number in the question. The target asks for a universal lower bound on the **peak**. It does not assume where the peak occurs.

## Two lamps

For two directions take the midpoint of the shorter arc between them. Both dot products are nonnegative, giving at least $3/5$ even after one light is covered. Antipodal lamps attain this bound because one dot product is always nonpositive. Four lamps at just two antipodal locations can leave $3+2/3$ at a pole. The regular square has a midpoint value of only about 2.148.

The program compares configurations using sampled observer angles. It retains repetitions and removes exactly one term at a tie.

## Further reading

[A potential theoretic minimax problem on the torus](https://arxiv.org/abs/1512.09169) studies minimax sums for concave kernels. Here the largest term is removed.

[Lean statements and supporting proofs](../Lanterns/Glare.lean) · [Reproduce the experiments](../experiments/lanterns.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
