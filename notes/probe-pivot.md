# A first query with influence

**EE-352 · Decision trees**

> **A binary tree alternates AND and OR at successive internal nodes. Each leaf is a different independent fair bit. Query leaves adaptively at unit cost until the output is forced. A bit's influence is the probability that flipping it changes the output. Is there an absolute c > 0 such that some optimal first query always has influence at least c times the largest influence?**

## Two rankings

Write $+$ for OR and multiplication for AND with fresh bits at every position. Read the eight leaves of

$$ (x+x)\big(x+(x+x)(x+xx)\big) $$

from left to right. For each possible first query, the table reports the influence and the [minimum expected cost](probe-detour.md) including that query.

| Leaf | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Influence times 128 | 47 | 47 | 51 | 15 | 15 | 27 | 9 | 9 |
| Cost times 256 | 834 | 834 | 882 | 1002 | 1002 | 978 | 1042 | 1042 |

Leaf 3 changes the most outputs, but either of the first two leaves is a better start. A zero on both settles the whole formula.

## Why subtraction works

AND and OR are monotone. For a fixed choice of the other bits, the effect of changing a zero to a one is either zero or one. Thus the influence is the difference of the two conditional success probabilities. Lean pads each residual tree with its unused bits before subtracting.

## Further reading

[Non-Depth-First Search against Independent Distributions on an AND-OR Tree](https://arxiv.org/abs/1709.07358) compares evaluation orders under independent leaf distributions.

[Lean statements and supporting proofs](../Probes/Pivot.lean) · [Reproduce the experiments](../experiments/probes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
