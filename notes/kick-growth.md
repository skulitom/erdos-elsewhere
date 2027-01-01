# The most unstable unit step

**EE-388 · Numerical stability**

> **A word uses m drifts D and m kicks K in any order. With real step t, D sends (q,p) to (q+tp,p) and K sends it to (q,p−tq). At t = 1 and m = 4k with k ≥ 1, is the largest absolute trace of the update matrix attained by repeating DDDDKKKK exactly k times?**

## Why four?

A block $D^jK^j$ at unit step has matrix

$$ \begin{pmatrix}1&j\\-j&1-j^2\end{pmatrix}. $$

Its determinant is one and its trace is $2-j^2$. For $j\ge3$ the larger eigenvalue magnitude is $(j^2-2+j\sqrt{j^2-4})/2$. Taking the $2j$-th root to compare growth per letter gives about 1.378, 1.390 and 1.368 for $j=3,4,5$.

## Repetition and mixing

The absolute traces for repeated blocks of four obey $u_0=2,u_1=14$ and $u_{k+2}=14u_{k+1}-u_k$ by the characteristic polynomial. The experiment compares the proposed pattern with every ordering through twelve letters of each kind. The remaining challenge is to rule out mixing shorter and longer runs, where the matrices need not have the same expanding direction.

## Further reading

[A New Optimality Property of Strang’s Splitting](https://arxiv.org/abs/2210.07048) gives context on stability intervals for second-order systems.

[Lean statements and supporting proofs](../Kicks/Growth.lean) · [Reproduce the experiments](../experiments/kicks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
