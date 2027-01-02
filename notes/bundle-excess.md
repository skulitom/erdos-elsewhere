# A gap of one coin

**EE-467 · Asymptotic extremal theory**

> **For 1 ≤ i ≤ n take prices pᵢ with p₁ = 1, pᵢ nondecreasing and pᵢ/i nonincreasing. Choose masses wᵢ ≥ 0 with pᵢ Σ_{j≥i} wⱼ ≤ 1 and (pᵢ/i) Σ_{j≤i} j wⱼ ≤ 1 for each i. Write R(n) for the largest Σ pᵢ wᵢ. Does R(n) − Σ_{i=1}^n (1 − √(i/(i+1))) converge as n tends to infinity?**

## A price list giving the whole sum

Take $p_i=\sqrt i$ and $w_i=1/\sqrt i-1/\sqrt{i+1}$. The tail constraint follows by telescoping. The prefix constraint follows by adding

$$i w_i \le 1/(2\sqrt i) \le \sqrt i-\sqrt{i-1}.$$

The resulting income is $G_n=\sum_{i=1}^n(1-\sqrt{i/(i+1)})$.

## A squeeze from opposite directions

Summation by parts with the tail bounds gives $R\le 1+\sum_{i<n}(1-p_i/p_{i+1})$. Using the prefix bounds and unit rates $q_i=p_i/i$ gives $R\le 1+\sum_{i<n}(1-q_{i+1}/q_i)$. The two ratios for edge $i$ multiply to $i/(i+1)$. Average the bounds and apply the arithmetic–geometric mean inequality on each edge to get

$$G_n\le R(n)\le 1+G_{n-1}.$$

These endpoints both grow like half the natural logarithm. The proposed convergence would isolate a constant correction contributed by the constraints at the two ends.

## Further reading

[Approximate Revenue Maximization with Multiple Items](https://arxiv.org/abs/1204.1846) compares simple selling formats with more general mechanisms. The flat demand model here restricts both the buyers and the offers.

[Lean statements and supporting proofs](../Bundles/Excess.lean) · [Reproduce the experiments](../experiments/bundles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
