# One mark may disappear

**EE-446 · Fault-tolerant dispersion**

> **On an n by n grid with cyclic rows and columns, place one mark in each row and each column. Rectangles use consecutive rows and consecutive columns, with area counted in cells. For Fibonacci size n = F(m), with F(0) = 0, F(1) = 1 and m ≥ 6, minimize the largest rectangle containing at most one mark. Is the answer (F(a)−1)(F(b)−1) for a = floor((m+4)/2), b = ceil((m+4)/2)?**

## A change of spacing

List the occupied columns in a fixed interval of rows as $c_1<\cdots<c_w$, extending periodically by $c_{i+w}=c_i+n$. For $w\ge2$ a rectangle containing at most one mark can reach from just after $c_i$ to just before $c_{i+2}$. Its width in cells is $c_{i+2}-c_i-1$.

The same search thus handles a missing mark by measuring two spacings at once. On the eight-row step-three board the first four rows and columns 4 through 7 contain only the mark at column 6.

## Shift the size

The predicted area is exactly the [empty-area candidate](rook-step.md) on the next Fibonacci board. In the step examples a maximizing rectangle can turn from a square into a nonsquare, or back, with just this one change of convention.

## Further reading

[Fibonacci lattices have minimal dispersion on the two-dimensional torus](https://arxiv.org/abs/1905.03856) studies the continuous torus, where boundaries need a different area convention.

[Lean statements and supporting proofs](../Rooks/One.lean) · [Reproduce the experiments](../experiments/rooks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
