# The last losing heap

**EE-044 · Impartial games**

> **Fix an integer r ≥ 2. Players alternate splitting one heap of stones into two nonempty unequal heaps, with the larger at most r times the smaller. A player with no move loses. For each fixed r, does the first player win from every sufficiently large single heap?**

## How a finite search can settle an infinite tail

Write $g(n)$ for the game value of one heap. Its options have values $g(a)\mathbin{\mathrm{xor}}g(b)$, for $a+b=n$ and $1\le a<b\le ra$. The value $g(n)$ is the least nonnegative integer missing from these options. A single heap loses precisely at value zero.

Suppose $L\ge5$ and the table contains only ones from $L$ through $(r+1)(L-1)$. For a larger $n$, the smaller part is at least $\lceil n/(r+1)\rceil\ge L$. By induction both children of every move have value one. An unequal split as near the middle as possible is legal for $n\ge5$. The option set is therefore precisely $\{0\}$ and the parent has value one.

| Ratio | Last zero | First entry of certified all-one tail | Checked through |
| --- | --- | --- | --- |
| 2 | 679 | 8461 | 25380 |
| 5 | 592 | 4767 | 28596 |

For $r=3$ the search sees no losing size after 3392 through 80000, but at the end the game values are still changing. A long absence of zeros alone gives no such induction.

## What is verified

The script checks each finite interval and its last preceding zero. Use `--large` for the full ranges. Lean gives the recurrence explicitly, checks small heaps and proves a lower bound on the smaller child and the value of a nonempty all-zero option list. The larger tables are checked by the Python experiment.

## Further reading

[Grundy’s Game](https://mathworld.wolfram.com/GrundysGame.html) describes the unrestricted unequal split. The extra ratio bound removes very unbalanced moves.

[Impartial games](https://sites.math.washington.edu/~riliu/480/notesse6.html) introduces the game values used to combine independent positions.

[Lean statements and supporting proofs](../Moves/Heap.lean) · [Reproduce the experiments](../experiments/moves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
