# Fibonacci steps on a grid

**EE-445 · Geometric discrepancy**

> **On an n by n grid with cyclic rows and columns, place one mark in each row and each column. Rectangles use consecutive rows and consecutive columns, with area counted in cells. Put F(0) = 0, F(1) = 1 and F(j+2) = F(j+1)+F(j). For n = F(m) with m ≥ 5, set a = floor((m+3)/2) and b = ceil((m+3)/2). Is the minimum possible largest empty area (F(a)−1)(F(b)−1), attained only by constant column steps ±F(m−2) modulo n from row to row?**

## A discrete measurement

A row interval of length $w$ leaves some columns unmarked. The longest cyclic run of such columns has length one less than the largest spacing between marks. Multiply that length by $w$. This is where the subtraction of one enters.

On eight rows the columns $0,3,6,1,4,7,2,5$ work. Rows 0 and 1 miss columns 4 through 7. The first four rows miss columns 4 and 5.

## A candidate formula

For $n=F_m$ put $a=\lfloor(m+3)/2\rfloor$ and $b=\lceil(m+3)/2\rceil$. The predicted area is $(F_a-1)(F_b-1)$. At 34 rows this is a seven by seven square.

To test uniqueness, build the columns in order. Every interval of rows completed so far must satisfy the proposed area bound. A violation survives the addition of all remaining rows. At the end also check the intervals crossing the join.

## Further reading

[Fibonacci lattices have minimal dispersion on the two-dimensional torus](https://arxiv.org/abs/1905.03856) studies the continuous torus, where boundaries need a different area convention.

[Lean statements and supporting proofs](../Rooks/Step.lean) · [Reproduce the experiments](../experiments/rooks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
