# Unit turns

**EE-072 · Lattice geometry**

> **Travel from (0,0) to (n,n) by positive integer steps (a,b) with strictly increasing slopes b/a. A longest route maximizes the number of steps. For each n ≥ 17, is there a longest route in which each two consecutive steps have determinant one, including the turns from (1,0) at the start and to (0,1) at the end?**

## Each turn spans a lattice cell

Write $[u,v]=u_xv_y-u_yv_x$. For integer steps with increasing slopes this is at least one. It equals the area of the parallelogram spanned by the steps. The two extra axis vectors only test the first vertical increment and the last horizontal increment. They contribute nothing to the route length or endpoint.

A turn of determinant one can be split by inserting $u+v$ between its vectors. Both new determinants are again one. The cost is a change of endpoint by $u+v$, which makes a construction at a specified $n$ harder.

## Nine and sixteen

At $n=9$ use

$$ (2,1),(3,2),(1,1),(2,3),(1,2). $$

A sixth step would require six different directions. The six cheapest positive coprime directions in order of coordinate sum cost a total of $2+3+3+4+4+5=21$, exceeding the budget $18$. Lean checks the route and its turns.

At $n=16$ one longest route is

$$ (5,1),(3,1),(2,1),(1,1),(2,3),(1,2),(1,3),(1,4). $$

Its first two steps have determinant two. The only other longest route reverses the list and swaps coordinates, moving the bad turn to the other end. The Python search explores all multiplicities of every direction that fit the remaining budget.

## Further reading

[Longest convex lattice chains](https://www.sciencedirect.com/science/article/pii/S0925772113001077) studies length in triangles. Here we fix the endpoints, exclude axis steps and impose a local determinant condition.

[Lean statements and supporting proofs](../Chains/Corners.lean) · [Reproduce the experiments](../experiments/chains.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
