# Every length in the square

**EE-158 · Extremal partitions**

> **Is there a fixed ε > 0 such that for arbitrarily large m a Young diagram of width and height m has every hook length from 1 to 2m−1 and its area A satisfies A² ≤ (2−ε)m³?**

## A construction with no gaps

Each square counts itself, its arm to the right and its leg below. The top left square gives $2m-1$. Choose an integer $2\le r\le m$ and make column $j$, starting at zero, have height

$$q_j=\max(r,m-(r-1)j).$$

The top $r$ rows span the full width. Their hooks in column $j$ cover the integer interval $[m-j+q_j-r,m-j+q_j-1]$. Its top endpoint drops by at most $r$ at each step, so these intervals touch or overlap. The last one starts at 1.

The area is $mr+\sum_{j=0}^{m-1}\max(0,m-r-(r-1)j)$. The sum differs from the area of a triangle of base $(m-r)/(r-1)$ and height $m-r$ by at most $m$. Taking $r$ nearest to $\sqrt{m/2}$ for large $m$ gives $A/m^{3/2}\to\sqrt 2$.

## What it costs to have long hooks

For $m\ge4$, each length from $\lceil 3m/2\rceil$ through $2m-1$ needs a square in both a row and a column of length at least $m/2$. There are at most $2A/m$ choices in each direction. Thus $\lfloor m/2\rfloor\le (2A/m)^2$.

At $m=7$, try $(7,7,3,3,3,2,1)$. The first two rows alone miss lengths 6 and 7, but the other rows help. The experiment enumerates every weakly decreasing list of seven rows with maximum seven and minimum at least one.

## Further reading

[The maximum hook length of d-distinct simultaneous core partitions](https://arxiv.org/abs/2209.09973) studies extremal hooks under restrictions on which lengths may appear.

[Lean statements and supporting proofs](../Hooks/Spectrum.lean) · [Reproduce the experiments](../experiments/hooks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
