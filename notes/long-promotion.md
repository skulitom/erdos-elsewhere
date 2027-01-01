# A long cycle in two rows

**EE-341 · Algebraic combinatorics**

> **In a word of T and B with no prefix containing more B than T, mark the first nonempty prefix with equal counts. Delete the initial T. If marked, change the B that ended that prefix to T and append B. Otherwise append T. Among words with m+2 T and m B, for m ≥ 6 is the largest least positive return time 4m²−2m−18, attained by T^(m−1) B T BB TT B^(m−3)?**

## A tableau in one line

Record a standard two-row Young tableau by writing T or B for the row containing each number in increasing order. Rows and columns increase exactly when row labels form a ballot word, with the entries in each row sorted. Promotion deletes the smallest entry and slides the smaller available neighbor from the right or below into the vacancy. Decrement all remaining labels and insert the largest in the final vacancy. The vacancy first drops to the bottom row when the original word first returns to equal counts. This gives the stated rule.

For $m=6$ the proposed word begins its trajectory with

```text
TTTTTBTBBTTBBB
TTTTBTBBTTBBBT
TTTBTBBTTBBBTT
TTBTBBTTBBTTTB
```

The first two moves send an unmatched T to the end. The third ends in B, after the initial T finds its match.

## Searching whole orbits

| $m$ | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Longest | 50 | 114 | 164 | 222 | 288 | 362 | 444 | 534 | 632 |

The search processes each orbit once. The break at six motivates keeping a cutoff. For larger sizes testing the displayed family only certifies the lower bound, leaving open the possibility of an even longer orbit.

## Further reading

[Orbit lengths for promotion on 2-row and near-hook tableaux](https://arxiv.org/abs/2510.03671) studies promotion orbits, including families with the bottom row fixed.

[Lean statements and supporting proofs](../Promotion/Long.lean) · [Reproduce the experiments](../experiments/promotion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
