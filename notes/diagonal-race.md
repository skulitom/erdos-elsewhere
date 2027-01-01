# The diagonal race

**EE-054 · Extremal growth**

> **Start with n lit cells of an n by n board in any positions that eventually fill it. At each tick every dark cell with at least two lit edge neighbors switches on permanently. At each time t from 0 to n−1, are there always at least (n−t)(n−t−1) dark cells?**

## The two dark triangles

Starting on the main diagonal, cell $(i,j)$ lights exactly at time $|i-j|$. An edge step changes the distance by at most one. Off the diagonal there are always two neighbors one level closer. These facts give the two directions of the claim by induction. The unlit cells after tick $t$ form two triangles with $(n-t)(n-t-1)$ cells altogether.

## A tight perimeter budget

Count perimeter in unit edges, including edges along the outside of the board. Adding a cell with $q$ lit neighbors changes the perimeter by $4-2q$. Order the additions within each tick arbitrarily. Each still has $q\ge2$, so perimeter never increases.

The full board has perimeter $4n$ and $n$ seeds have perimeter at most $4n$. Thus any successful start with exactly $n$ seeds has no adjacent seeds. Every later addition sees exactly two earlier neighbors and no two cells lit in the same tick are adjacent. Otherwise one of the additions would strictly decrease the perimeter. This explains why the question is sensitive to the exact seed budget.

## The original cost question

Sum the dark counts over $t\ge0$. Each cell contributes its lighting time, including zero for an initial seed. The conjectured inequalities would give a lower bound of

$$ \sum_{u=1}^n u(u-1)=\frac{n^3-n}{3}. $$

The script visits every $n$-subset for sides two through six and records separate maxima at each time. Lean checks the diagonal on a three-by-three board and proves the numerical bound at time zero.

## Further reading

[Smallest percolating sets in bootstrap percolation on grids](https://arxiv.org/abs/1907.01940) provides background on minimum-size sets. The daily profile is the extra statistic here.

[Lean statements and supporting proofs](../Glow/Waiting.lean) · [Reproduce the experiments](../experiments/glow.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
