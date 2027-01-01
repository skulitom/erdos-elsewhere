# The value of leaving a branch unfinished

**EE-349 · Sequential decision theory**

> **A binary tree alternates AND and OR at successive internal nodes. Each leaf is a different independent fair bit. Query leaves adaptively at unit cost until the output is forced. Is the least expected cost under the rule that each subtree must be resolved before leaving it at most a universal constant times the unrestricted optimum?**

## A reason to return later

Write $+$ for OR and multiplication for AND. Every appearance of $x$ is a fresh bit. Consider

$$ (x+x)\big(xx+x(x+x)\big). $$

At an AND node testing $A$ before $B$ costs $D(A)+p(A)D(B)$ in expectation if $p$ is the probability of truth and $D$ the optimal depth-first cost. For OR use $1-p(A)$ instead. Minimizing over both orders gives $223/64$ for the displayed tree.

Start instead at the **single factor** in $x(x+x)$. If its value is zero the reduced tree is $(x+x)(xx)$ and costs $15/8$ depth first. If one, the reduced tree is $(x+x)(xx+(x+x))$ and costs $93/32$ depth first. This adaptive plan costs $217/64$, a strict improvement.

## Exact arithmetic

For unrestricted evaluation, try each available bit and recurse on the two simplified trees. A constant costs zero. Lean gives each remaining level a factor of two, including unused levels after the result is forced. This makes all costs integers before the final normalization.

## Further reading

[Non-Depth-First Search against Independent Distributions on an AND-OR Tree](https://arxiv.org/abs/1709.07358) compares evaluation orders under independent leaf distributions.

[Lean statements and supporting proofs](../Probes/Detour.lean) · [Reproduce the experiments](../experiments/probes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
