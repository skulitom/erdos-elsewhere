# How much area can change?

**EE-073 · Extremal geometry**

> **Travel from (0,0) to (n,n) by positive integer steps (a,b) with strictly increasing slopes b/a. A longest route maximizes the number of steps. Write A for twice the area between a route and the diagonal. For every n ≥ 1, do any two longest routes have A-values differing by at most 2n^(5/3)?**

## A formula with no integration

For a route with steps $v_i$, the shoelace formula gives

$$ A=\sum_{i<j}\det(v_i,v_j). $$

The diagonal contributes zero, and the terms are positive. For $n=9$ the routes

$$
\begin{aligned}
&(2,1),(3,2),(1,1),(2,3),(1,2),\\
&(4,1),(2,1),(1,1),(1,2),(1,4)
\end{aligned}
$$

give 22 and 44. Six steps would cost at least 21 units of coordinate sum, while only 18 are available. The Lean target cubes the inequality to use only integer arithmetic.

## Why a power of five thirds?

Here is a lower-bound construction. For a large prime $p$ take every positive primitive direction of coordinate sum below $p$, once each. Add $m=\lfloor p/8\rfloor$ reflected pairs $(a,p-a),(p-a,a)$. In one route use the $m$ smallest positive $a$. In another take the $m$ largest integers below $p/2$. These vectors are primitive by primality. Sort by slope in both cases. Reflection makes both endpoints $(n,n)$ with the same $n$. All the vectors have the cheapest possible total cost for that many directions, so both routes are longest.

A base vector of coordinate sum $s$ and horizontal fraction $x$ contributes

$$ sp\big(|x-a/p|+|x-(1-a/p)|\big) $$

to the doubled area from interactions with one added pair. Moving the pair outward never decreases this expression. For $3/8\le x\le5/8$ it increases by at least $sp/2$ between the two choices. The base vectors in this sector have total cost of order $p^3$. For instance, restrict both coordinates to $[p/3,3p/8]$. A positive proportion are coprime, since the union bound over common divisors $d\ge2$ excludes at most a fraction $\sum_{d\ge2}1/d^2+o(1)<1$.

Over $m$ pairs the gain is of order $p^5$. All interactions among the added vectors together cost only $O(p^4)$ in absolute area. Since $n$ is of order $p^3$, this supplies a gap of order $n^{5/3}$. It leaves the proposed upper constant undecided.

## Further reading

[Lattice convex chains in the plane](https://arxiv.org/abs/math/0612770) studies planar lattice chains and limit shapes. Here the quantity of interest is the spread between optimizers with identical endpoints.

[Lean statements and supporting proofs](../Chains/Area.lean) · [Reproduce the experiments](../experiments/chains.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
