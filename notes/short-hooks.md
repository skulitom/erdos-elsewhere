# A square with a ledge

**EE-159 · Extremal hook moments**

> **Build a Young diagram of m rows of length w, where w is m or m+1, followed by one row of length r with 0 ≤ r < w, omitted if empty. Among diagrams of the same area does it minimize the sum of pth powers of hook lengths for every integer p ≥ 2?**

## Paying for long arms and legs

The hook of a square contains itself, the squares to its right in the same row and those below in the same column. Consider these two pictures with their hook lengths written in order.

| Rows | Hook lengths by row | Sum | Sum of squares | Sum of cubes |
| --- | --- | ---: | ---: | ---: |
| $(3,2,1)$ | $5,3,1$ / $3,1$ / $1$ | 14 | 46 | 182 |
| $(3,3)$ | $4,3,2$ / $3,2,1$ | 15 | 43 | 135 |

The first power has a simple explanation. Each square contributes once, then once to the hook of each square to its left and each square above it. With indices starting at zero the sum is $\sum (1+i+j)$, so building along successive diagonals is optimal.

At the second power a different identity enters. For area $n$, the sum is $n^2+\sum(i-j)^2$. This favors keeping squares close to the main diagonal while including every square above and to the left of any chosen square.

For the proposed shape, take $m=\lfloor\sqrt n\rfloor$ and choose the larger of $m$ and $m+1$ that permits $mw\le n$. The remainder is a single short row. At $n=10$ this gives $(3,3,3,1)$ and a cubic cost of 541. Its transpose works equally well.

## Further reading

[Sum of squares of hook lengths and contents](https://arxiv.org/abs/2403.05072) gives a useful identity for the second moment.

[Lean statements and supporting proofs](../Hooks/Shortest.lean) · [Reproduce the experiments](../experiments/hooks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
