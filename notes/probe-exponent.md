# A seven-tenths power law

**EE-350 · Average-case complexity**

> **A binary tree alternates AND and OR at successive internal nodes. Each leaf is a different independent fair bit. Query leaves adaptively at unit cost until the output is forced. For every such tree with n leaves, is its minimum expected cost A bounded by A^10 ≤ n^7?**

## Equal subtrees

For an AND of two independent copies, each with probability $p$ of returning true and [depth-first cost](probe-detour.md) $D$, the new pair is $(p^2,(1+p)D)$. For an OR it is $(1-(1-p)^2,(2-p)D)$. Starting with a fair bit and using OR, AND, OR, AND gives

| Leaves | Probability | Depth-first cost |
|---:|---:|---:|
| 2 | $3/4$ | $3/2$ |
| 4 | $9/16$ | $21/8$ |
| 8 | $207/256$ | $483/128$ |
| 16 | $(207/256)^2$ | $223629/32768$ |

At four leaves, $21/8=2.625$ is quite close to $4^{0.7}\approx2.639$. The 16-leaf cost also comes close.

## Shape matters

At eight leaves the largest unrestricted optimum in the search is $507/128$, higher than the balanced cost above. The maximizing tree can have an AND at the root, one OR of two leaves as its small child and a larger OR of a two-leaf AND and a four-leaf balanced AND as its other child. A proof must handle very unequal splits.

## Further reading

[Non-Depth-First Search against Independent Distributions on an AND-OR Tree](https://arxiv.org/abs/1709.07358) compares evaluation orders under independent leaf distributions.

[Lean statements and supporting proofs](../Probes/Hardest.lean) · [Reproduce the experiments](../experiments/probes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
