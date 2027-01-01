# One retained leaf

**EE-366 · Probability generating functions**

> **Start with one root. A schedule has m generations of type 2 and m of type 3 in any order. In type k each current vertex independently has k children with probability 1/k and none otherwise. Retain each vertex of the final level independently with probability p. For every 0 < p < 1 and m ≥ 1, does placing all the type 3 generations first maximize the probability of retaining exactly one vertex?**

## Track two coefficients

If a subtree produces no retained leaves with probability $a$ and exactly one with probability $b$, one earlier type $k$ changes these to

$$ a'=(k-1+a^k)/k,\qquad b'=a^{k-1}b. $$

Start at $(1-p,p)$ and process the schedule from right to left. For a schedule $w$ let $B_w$ be the resulting singleton probability. With two generations

$$ B_{32}-B_{23}=\frac{p^4(1-p)(4-p)}{12}. $$

At $p=1/2$ the two probabilities are $25/256$ and $17/192$.

## The obstruction to a swap proof

The two-generation comparison also changes the chance of zero retained leaves. In the presence of an earlier generation, that chance enters the factor $a^{k-1}$ multiplying the singleton probability. A local gain for the pair must survive these multipliers. For [two retained leaves](branch-pair.md) even the preferred order of a single pair varies with $p$.

## Further reading

[A unifying approach to branching processes in varying environments](https://arxiv.org/abs/1703.01960) studies survival and extinction for time-dependent offspring laws.

[Lean statements and supporting proofs](../Generations/Singleton.lean) · [Reproduce the experiments](../experiments/generations.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
