# One spare light

**EE-052 · Fault-tolerant growth**

> **On an odd n by n board, n ≥ 3, choose n+1 lights. One chosen light fails to start but can turn on later. Each tick every dark cell with at least two lit edge neighbors lights up permanently. Are the only choices that fill the board after every possible failure the following pattern and its reflection? Number rows and columns from zero. Choose (0,0), (n−1,n−1) and all pairs of even coordinates differing by two.**

## A failed light can still switch on

Consider side seven. The proposed seeds are the stars in

```text
*.*....
.......
*...*..
.......
..*...*
.......
....*.*
```

Erase any one star and begin the process with the remaining seven. Erasure changes only the starting set. No cell is permanently blocked.

## Why the search is small

An empty boundary row stays dark forever. So do two consecutive empty rows anywhere, since a cell in them has at most one neighbor outside. A robust starting set must therefore meet each boundary row and each pair of consecutive rows in at least two places.

For even $n$, take the top and bottom rows separately and partition the rest into adjacent pairs. This requires at least $n+2$ seeds. For odd $n$, take the top row separately and pair off the rest. Now the lower bound is exactly $n+1$, so every part gets exactly two seeds. Pairing from the other end gives the same equalities. Subtraction forces the row counts to be $2,0,2,0,\ldots,2$. The column counts follow in the same way.

Delete the empty lines in the **description of the seed set**, then enumerate binary matrices with every line sum two. Restore the empty lines before testing growth. At side eleven there are 67950 such matrices. Just two pass all twelve deletion tests.

## Timing and formal scope

A growing board either gains at least one lit cell or has stabilized, so $n^2$ ticks suffice as a finite cutoff. Lean uses row-major indices and proves persistence, absence of wraparound and the first update after a corner fails.

## Further reading

[Smallest percolating sets in bootstrap percolation on grids](https://arxiv.org/abs/1907.01940) studies minimum-size starting configurations. The extra constraint here is robustness to the loss of any one seed.

[Lean statements and supporting proofs](../Glow/Spare.lean) · [Reproduce the experiments](../experiments/glow.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
