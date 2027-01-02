# Six equally likely triples

**EE-460 · Balanced subsequences**

> **A word has m copies each of A and B. Select three positions uniformly without replacement and read them in order. For every sufficiently large even m with m congruent to 0 or 1 modulo 3, can the word be arranged so that all six triples containing both letters are equally likely?**

## One exact witness

```text
AABAAABBBBBBBBBAAABBAAAAAABAAABBBBBA
```

There are 816 copies each of AAA and BBB. Every other triple has 918 embeddings.

## Necessary arithmetic

There are $m\binom m2$ triples with two A's. The common count must be $m^2(m-1)/6$, excluding $m\equiv2\pmod3$. Equality between AAB and BAA also forces half the unlike pairs to be AB. Indeed a B preceded by $j$ A's contributes $\binom j2-\binom{m-j}2=(m-1)(2j-m)/2$ to the difference. Summing over B gives the parity obstruction.

For a search one can compare the first two power sums of the positions of the A's and B's. In the witness the two sums match, yet the six counts are verified separately.

## Further reading

[The Input and Output Entropies of the k-Deletion/Insertion Channel](https://arxiv.org/abs/2202.03024) studies conditional entropies of deletion and insertion channels. The collision counts here use multiplicities of surviving words.

[Lean statements and supporting proofs](../Traces/Fair.lean) · [Reproduce the experiments](../experiments/traces.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
