# Stop partway through the quotas

**EE-221 · Shapley–Shubik power**

> **Voters with positive integer weights wᵢ of sum T and maximum M arrive in uniform random order. Let pᵢ(q) be the probability voter i takes the running sum from below q to at least q. For 1 ≤ h ≤ T, is ∑ᵢ |∑_{q=1}^h pᵢ(q) − h wᵢ/T| always at most M/4?**

## Watch the decisive voter

Voters arrive in a uniform random permutation. If the running weight first reaches or exceeds quota $q$ when voter $i$ arrives, that voter is pivotal. Write $p_i(q)$ for the probability, also called the Shapley–Shubik index at that quota. All voters are labeled even when weights coincide.

In any one order, the thresholds $1,\ldots,T$ are partitioned into intervals of lengths $w_i$. So $\sum_{q=1}^T p_i(q)=w_i$. The question concerns the error from stopping before the whole interval has been counted.

Lean counts orders by listing each subset of other voters. When a size $s$ subset has weight below $q$ but reaches it with $i$, add $s!(n-1-s)!$. The formal inequalities clear the common denominator $n!$ and the total weight.

## A quarter in the limit

Let $M$ be even and add a weight-$M$ voter to $M$ voters of weight one. Its position among the small voters is uniform. For $h\le M$, its expected number of pivotal thresholds in the prefix is $h(h+1)/(2(M+1))$. The proportional target is $h/2$.

The small voters all have the same error, of the opposite sign, and signed errors sum to zero. Thus the total absolute error is $h(M-h)/(M+1)$. At $h=M/2$ this approaches one quarter of $M$ in relative terms.

For weights $1,1,1,5$ the errors at $h=2$ are $1/6,1/6,1/6,-1/2$. The absolute sum is one.

## Further reading

[Manipulating the quota in weighted voting games](https://www.sciencedirect.com/science/article/pii/S0004370212000021) studies how quota changes affect voting power.

[Lean statements and supporting proofs](../Quotas/Prefix.lean) · [Reproduce the experiments](../experiments/quotas.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
