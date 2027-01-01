# Watching the largest label

**EE-344 · Symbolic dynamics**

> **In a word of T and B with no prefix containing more B than T, mark the first nonempty prefix with equal counts. Delete the initial T. If marked, change the B that ended that prefix to T and append B. Otherwise append T. With m+2 T and m B, record the last letter initially and after every move forever. Do constants C,d in the natural numbers bound the number of starting words giving any one record by C·m^d for all m ≥ 1?**

## Five visible steps

The words below have eight B each. Five steps of [promotion](long-promotion.md) exchange them.

```text
TTTTTBBTTTBBBTTBBB
TTTTTBBBTTBBTTTBBB
```

The first five observations from either one are BTTBB. Every further block of five repeats this record. Even an observer with unlimited time cannot locate the starting position on this ten-step orbit.

## Counting records

For each orbit write down its cyclic observation string. If the orbit has length $L$ but the least period of this string is $p$, then $L/p$ starting words yield each visible phase. Distinct orbits can also contribute to the same record. Use the smallest rotation of the primitive string as a key and add these contributions before taking a maximum.

The apparent formula $\lfloor m/2\rfloor-2$ for $8\le m\le12$ already fails at 13. A string repeating TTBBBB has six preimages at that size. The experiment includes this larger search behind `--thirteen`.

## Further reading

[Orbit lengths for promotion on 2-row and near-hook tableaux](https://arxiv.org/abs/2510.03671) studies promotion orbits, including families with the bottom row fixed.

[Lean statements and supporting proofs](../Promotion/Sensor.lean) · [Reproduce the experiments](../experiments/promotion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
