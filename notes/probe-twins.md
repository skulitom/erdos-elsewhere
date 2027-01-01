# Equal success, unequal work

**EE-351 · Boolean function analysis**

> **A binary tree alternates AND and OR at successive internal nodes. Each leaf is a different independent fair bit. Query leaves adaptively at unit cost until the output is forced. For arbitrarily large n, can two n-leaf trees have the same probability of a true output while the more expensive tree has optimal expected cost at least n^(1/3) times that of the cheaper tree?**

## Two ways to get 21

Use $+$ for OR, juxtaposition for AND, and a fresh bit at every $x$. The trees

$$ (x+x)(xx+xx),\qquad x\big(x+x(x+xx)\big) $$

each return true on 21 of 64 assignments. In the first tree the two factors succeed with probabilities $3/4$ and $7/16$. In the second, starting at the innermost product, the probabilities are $1/4,5/8,5/16,21/32,21/64$.

The optimal [evaluation costs](probe-detour.md) are $105/32$ and $63/32$. In the nested expression the successive exposed bits can each finish the computation with probability one half. Its expected cost is the sum of the six terms $1,1/2,\ldots,1/32$.

## A constraint on amplification

Replacing each bit in an outer tree by an independent copy of one of the two examples preserves the equality of output probabilities between the two constructions. It need not multiply the ratio of optimal costs. A policy can move between copies before resolving any one of them.

## Further reading

[Non-Depth-First Search against Independent Distributions on an AND-OR Tree](https://arxiv.org/abs/1709.07358) compares evaluation orders under independent leaf distributions.

[Lean statements and supporting proofs](../Probes/Twin.lean) · [Reproduce the experiments](../experiments/probes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
