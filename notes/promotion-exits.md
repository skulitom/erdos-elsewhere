# How often does the slide drop?

**EE-342 · Orbit statistics**

> **In a word of T and B with no prefix containing more B than T, mark the first nonempty prefix with equal counts. Delete the initial T. If marked, change the B that ended that prefix to T and append B. Otherwise append T. With m+k T and m B for positive m,k, is the fraction of moves appending B in one full orbit always at most m/(m+k)?**

## Balance a row sum

Under [promotion](long-promotion.md) the appended letter records the row of the new largest label. Let $L=2m+k$, and let $S$ be the sum of the one-based positions of B. A move that appends T decreases $S$ by $m$. A move whose first return to equal counts is at position $j$ instead changes $S$ by $-m+(L+1-j)$. When summed around a cycle the changes vanish.

Since $j\ge2$, this proves a **lower** bound $m/(L-1)$ for the fraction of moves appending B. The proposed upper bound would require the average of $j$ over just the B moves to be at most $m+1$.

## Two short cycles

With five T and three B, the initial word TTTTTBBB has last-letter readout BTTBB over its cycle. The initial word TTTBTBTB has readout BTTBTBT. Cyclically shifting these to read the appended letters does not change their frequencies. They reach the two bounds $3/5$ and $3/7$.

## Further reading

[Orbit lengths for promotion on 2-row and near-hook tableaux](https://arxiv.org/abs/2510.03671) studies promotion orbits, including families with the bottom row fixed.

[Lean statements and supporting proofs](../Promotion/Exits.lean) · [Reproduce the experiments](../experiments/promotion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
