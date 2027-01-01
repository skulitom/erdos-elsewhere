# The quietest frame

**EE-167 · Extremal incidence geometry**

> **Runners with speeds 0 through n−1 start at integer positions. Each adjacent pair of speeds must meet in the time interval [0,n−1]. For some c > 0 and arbitrarily large n can every integer frame in that interval show at most (1−c)n distinct occupied positions?**

## Crowded from the start

Write $g_i=b_i-b_{i+1}$ for the difference of initial positions, slower minus faster. Require $0\le g_i\le n-1$. Every crossing time is the average of a block of gaps, so it too lies in the window. A group of size $k$ at a single position saves $k-1$ dots.

At $n=7$ use gaps $(0,2,0,6,4,6)$. The frame savings are $(2,2,2,3,2,2,2)$.

## Protect the two ends

Take $M=2^d$, $n=2M+1$ and let $K$ be the largest power of two at most $M/(16(d+1))$, for $d$ large. A block of $L+2$ runners with gaps $0,2,\ldots,2L$ has pair meetings at $i+j-1$ in local indices. At time $t$ from 0 to $2L$ it saves at least $(1+\min(t,2L-t))/2$ dots, by counting pairs with that sum.

Use one block with $L=M$ for the middle. For each power of two $s$ from 1 through $K$, add $K/s$ blocks with $L=2s$. These save at least $K/2$ at every time in $[s,2s]$ and the smallest blocks cover time zero too. Make a second collection with gaps $2M-g_i$ to cover the other end by reversal.

The two extra collections use at most $8(d+1)K$ runners altogether. Join blocks by zero gaps and fill spare places the same way. Coincidences between blocks can only increase savings. This leaves a logarithmic gap to a positive fraction.

## Further reading

[Algebraic Methods in Discrete Analogs of the Kakeya Problem](https://arxiv.org/abs/0812.1043) studies geometric incidence problems with lines and directions. Here the slopes and the times of observation are prescribed.

[Lean statements and supporting proofs](../Runners/Quiet.lean) · [Reproduce the experiments](../experiments/runners.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
