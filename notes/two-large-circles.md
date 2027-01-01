# Two large boundary circles

**EE-333 · Discrete conformal geometry**

> **On {0,…,2n}² use positive radii. At each interior site impose x²(a+b+c+d) = ab(c+d)+cd(a+b), with x its radius and a,b,c,d the four side neighbors. Give two noncorner boundary sites radius T > 1 and all other boundary sites radius one. For every n ≥ 2 is the largest possible center radius attained either at the midpoints of adjacent sides or at two neighboring sites on one side including its midpoint?**

## Where the equation comes from

Two orthogonally intersecting circles of radii $x$ and $a$ give an angle $2\arctan(a/x)$ at the first center between the two intersection points. Four such angles should add to $2\pi$. Equivalently, the four arctangents add to $\pi$. Expand the imaginary part of $(x+ia)(x+ib)(x+ic)(x+id)$ to obtain the polynomial equation in the question. Positivity puts the sum of angles strictly between zero and $2\pi$ before doubling, so the polynomial condition suffices as well.

In logarithmic radii the sum of the four outgoing fluxes vanishes, with $\phi(t)=2\arctan(e^t)-\pi/2$ on a log difference $t$. Its primitive from zero is strictly convex, even and grows linearly at infinity. Summing that primitive over edges with fixed boundary gives a coercive, strictly convex energy in the interior variables. This gives existence and uniqueness of the radii. No further embedding condition is imposed.

## A competition between placements

At $n=3$ the adjacent-side midpoints give a center radius of about 1.38245 at $T=16$, best in the numerical search. At $T=10^{12}$ their value is about 1.48549, while neighbors on the same side give 1.50747. These comparisons use floating-point iteration.

## Further reading

[Bücking, Approximation of conformal mappings by circle patterns](https://arxiv.org/abs/0806.3833) develops radius equations and comparison methods for circle patterns.

[Lean statements and supporting proofs](../Radii/Pair.lean) · [Reproduce the experiments](../experiments/radii.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
