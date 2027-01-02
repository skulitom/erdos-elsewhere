# Does a tent maximize variance on the wrapped board?

**EE-595 · Metric geometry of the torus**

> **Put real numbers on an n by n board with opposite sides identified. Allow changes of at most one under every king move, including diagonal moves across seams. For n ≥ 4, is the variance at a uniform square at most that of the function min(i,n−i), where i is the column numbered from zero?**

## Turn a line into a circle

Enumerate the columns in the order $0,1,-1,2,-2,\ldots$ modulo $n$, stopping before a repeat. Every initial segment is an arc. Its closed neighborhood adds two sites until the cycle is full. No nonempty set of the same size has a smaller neighborhood.

This replaces the one-site growth rule in [the cube question](kings-cube.md). Sort columns and rows in this folded order. A sorted prefix of size $s$ on one line controls the prefix of size $\min(n,s+2)$ on a neighboring line. After sorting both ways, the value at ranks $(i,j)$ is at most one above the value at $(\max(0,i-2),\max(0,j-2))$. Conversely these inequalities suffice since a cyclic step changes rank by at most two.

## A larger memory

The experiment keeps two rows at a time. With $n=7$, the tent has values $0,1,2,3,3,2,1$ in ordinary cyclic order. Its variance is $52/49$. The transfer gives exactly $2548$ after multiplying by $7^4$.

## Further reading

[On the spread of random graphs](https://arxiv.org/abs/0902.1156) uses maximum variance of a Lipschitz function as a graph invariant. Here the graphs are deterministic and include diagonal moves.

[Lean statements and supporting proofs](../Kings/Torus.lean) · [Reproduce the experiments](../experiments/kings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
