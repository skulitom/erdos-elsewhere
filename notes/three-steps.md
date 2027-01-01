# Trade three steps

**EE-075 · Reconfiguration**

> **Travel from (0,0) to (n,n) by positive integer steps (a,b) with strictly increasing slopes b/a. A longest route maximizes the number of steps. For every n ≥ 1, can any longest route be turned into any other by repeatedly replacing at most three of its step vectors, then sorting the new list by slope, with a longest route after each move?**

## The first obstruction

At $n=11$ both longest routes contain $(1,1),(1,2),(2,1)$. The remaining vectors are

$$
\begin{aligned}
&(1,3),(2,3),(4,1),\\
&(1,4),(3,1),(3,2).
\end{aligned}
$$

Each triple sums to $(7,7)$. The two routes therefore differ by a legal three-vector exchange. Since the enumeration gives just these two routes, no detour can connect them by smaller moves. Lean checks both routes and the size of their difference.

## Components can contain several routes

For $n=84$ the longest routes have 26 steps. They share 21 vectors. The other five in each are listed below.

| Route | Remaining vectors |
| --- | --- |
| A | (1,8), (2,7), (4,5), (7,2), (9,1) |
| B | (1,8), (2,7), (5,4), (7,3), (8,1) |
| C | (1,8), (3,7), (4,5), (7,2), (8,1) |
| D | (1,9), (2,7), (5,4), (7,2), (8,1) |

A and C are connected by a two-step trade, as are B and D. Every other pair needs at least three replacements in a direct move.

## Testing connectivity

Increasing slopes give a canonical order on every subset. For an exchange budget $r$ and length $k$, put routes together when they share a sublist of $k-r$ vectors, allowing gaps. The script enumerates these keys and merges connected components. When $k<r$, the empty sublist suffices.

## Further reading

[Longest convex lattice chains](https://www.sciencedirect.com/science/article/pii/S0925772113001077) treats maximum length. We look at the graph of routes attaining a maximum under fixed endpoints.

[Lean statements and supporting proofs](../Chains/Count.lean) · [Reproduce the experiments](../experiments/chains.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
