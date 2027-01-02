# A three-size shop

**EE-465 · Extremal pricing**

> **For 1 ≤ i ≤ 3 take prices pᵢ with p₁ = 1, pᵢ nondecreasing and pᵢ/i nonincreasing. Choose masses wᵢ ≥ 0 with pᵢ Σ_{j≥i} wⱼ ≤ 1 and (pᵢ/i) Σ_{j≤i} j wⱼ ≤ 1 for each i. Must Σ pᵢ wᵢ ≤ 7/5?**

## Read the inequalities as a shop

A buyer of type $i$ values each of $i$ goods at $p_i/i$ and all other goods at zero. A menu asks $p_j$ for any $j$ goods. Smaller purchases are too dear per item and larger ones cost at least as much. Buying $i$ goods is therefore optimal, tied with walking away. Break ties toward the larger payment.

A single price $p_i$ for the whole lot earns the first expression. A common unit price $p_i/i$ earns the second if the rates are distinct. With equal rates take the **last** index in the tie to include all eligible buyers. Similarly the first tied index controls a bundle price. Intermediate prices cannot do better.

## A candidate extremizer

| Count wanted | Total price | Mass | Bundle test | Unit test |
| --- | --- | --- | --- | --- |
| 1 | 1 | 2/5 | 1 | 2/5 |
| 2 | 5/3 | 2/5 | 1 | 1 |
| 3 | 5/3 | 1/5 | 1/3 | 1 |

Here the last bundle test is a redundant inequality. The actual bundle at that price sells to **both** larger types. The open-ended part of the exercise is to control all possible price and mass choices simultaneously.

## Further reading

[Approximate Revenue Maximization with Multiple Items](https://arxiv.org/abs/1204.1846) compares simple selling formats with more general mechanisms. The flat demand model here restricts both the buyers and the offers.

[Lean statements and supporting proofs](../Bundles/Three.lean) · [Reproduce the experiments](../experiments/bundles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
