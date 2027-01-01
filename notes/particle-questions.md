# How much is the freedom to change your mind worth?

**EE-398 · Adaptive search and lattice gases**

> **Choose uniformly from all subsets of an n by n grid with no two cells sharing a side. Identify the whole subset by asking whether individual cells belong to it. Let A be the least expected question count for adaptive play and P the least for a fixed cell order that skips forced answers. Is P−A ≥ c n² for some c > 0 and all sufficiently large n?**

## A difference of one question in 63 games

Take the hidden particles of [EE-309](quiet-square.md) and give the observer the choice of questions from [EE-349](probe-detour.md). A yes forces every side neighbor to be empty. All other unqueried cells can still go either way, since the unknown part may be empty or consist of just that cell.

At side three, start at a corner. A no leaves 42 possible configurations whose optimal continuations cost 240 questions in total. A yes leaves 21 possibilities costing 95 further questions. The total is $63+240+95=398$. An optimal fixed order simply scans row by row. Its query counts across the 63 boards are $63,42,50,42,42,34,50,34,42$, totaling 399.

## Two recurrences

Let $Z(S)$ count the independent sets on the cells in $S$, and let $N(v)$ denote the side neighbors of $v$. Use total costs, dividing by $Z(V)$ for the whole board $V$ only at the end. For adaptive play on the remaining set,

$$ A(S)= Z(S)+\min_{v\in S}\bigl(A(S\setminus\{v\})+A(S\setminus(\{v\}\cup N(v)))\bigr). $$

For a fixed order let $F(S)$ be the total contribution of the ordered prefix whose cells are $S$, minimized over its orders. Put $v$ last in that prefix. The test at $v$ happens exactly when all its earlier neighbors are empty. Hence

$$ F(S)=\min_{v\in S}\bigl(F(S\setminus\{v\})+Z(V\setminus(S\cap N(v)))\bigr). $$

Both costs vanish on the empty set. The small positive gaps could accumulate throughout the grid or come mainly from the boundary. The question distinguishes these possibilities.

## Further reading

[Improved Mixing Condition on the Grid for Counting and Sampling Independent Sets](https://arxiv.org/abs/1105.0914) studies the underlying hard-core model on the square lattice.

[Non-Depth-First Search against Independent Distributions on an AND-OR Tree](https://arxiv.org/abs/1709.07358) compares possible query orders in another search problem.

[Lean statements and supporting proofs](../Confluence/Search.lean) · [Reproduce the experiments](../experiments/confluence.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
