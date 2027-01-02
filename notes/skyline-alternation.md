# A sign change at order twenty-eight

**EE-535 · High differences**

> **At k equally spaced sites take independent uniform heights on [0,1]. Let pₖ be the probability that the line from the first point to the last lies strictly above every intermediate point. For r ≥ 0 put Dᵣ = ∑ⱼ₌₀ʳ (−1)ʲ C(r,j)pⱼ₊₂. Is Dᵣ positive for 0 ≤ r ≤ 27 and negative for every r ≥ 28?**

## Integrating one polynomial

Call the higher endpoint $y$ and the lower one $uy$. Conditional on these heights each intermediate sample has a known probability of lying below the line. The Jacobian is $y$. Integrating out $y$ gives

$$p_k=\frac{2}{k(k-1)^{k-2}}\int_0^1\prod_{j=1}^{k-2}\big(j+(k-1-j)u\big)\,du.$$

Thus $p_2=1$, $p_3=1/2$ and $p_4=31/108$. The recurrence in Lean multiplies out the factors one by one and divides each coefficient by its new exponent after integration.

## A tempting representation fails

If $p_{j+2}$ were the $j$th moment of a random variable $X$ in the unit interval, then $D_r$ would be the mean of $(1-X)^r$. Instead

$$D_{27}\approx 0.0000898210,\qquad D_{28}\approx-0.0000370909.$$

These tiny differences are vulnerable to cancellation. The experiment floors each exact probability after multiplying by $10^{180}$. At order $r$ the absolute error in the scaled answer is at most $2^r$, the sum of the absolute binomial weights. Every reported sign is separated from zero by more than this bound.

## Further reading

[Sequential visibility-graph motifs](https://arxiv.org/abs/1512.00297) studies visibility patterns for random sequences. These differences involve many window lengths simultaneously.

[Lean statements and supporting proofs](../Skyline/Alternation.lean) · [Reproduce the experiments](../experiments/skyline.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
