# Does the best discount bend down?

**EE-466 · Nonlinear optimization**

> **For 1 ≤ i ≤ n take prices pᵢ with p₁ = 1, pᵢ nondecreasing and pᵢ/i nonincreasing. Choose masses wᵢ ≥ 0 with pᵢ Σ_{j≥i} wⱼ ≤ 1 and (pᵢ/i) Σ_{j≤i} j wⱼ ≤ 1 for each i. For every n ≥ 2, is the maximum of Σ pᵢ wᵢ attained with nonincreasing increments pᵢ − pᵢ₋₁, where p₀ = 0?**

## Two readings of a discount

Total prices $(1,1,3/2)$ have unit rates $1,1/2,1/2$, but the marginal cost of adding the third good exceeds that of adding the second. So the new requirement cuts out genuinely feasible price shapes.

The optimization is joint. Replacing one price directly by a point on its concave majorant increases income at fixed weights, but may violate either of the two benchmark constraints. See [EE-465](bundle-three.md) for the buying model.

## A finite test

Fix a rational grid of prices with first price one. For each candidate, the remaining problem in the weights is linear and bounded. The experiment checks vertices using integer determinants, including vertices on faces where some type has zero mass. It compares the two maxima on the same grid. A successful test on a grid does not settle the unrestricted question.

## Further reading

[Approximate Revenue Maximization with Multiple Items](https://arxiv.org/abs/1204.1846) compares simple selling formats with more general mechanisms. The flat demand model here restricts both the buyers and the offers.

[Lean statements and supporting proofs](../Bundles/Shape.lean) · [Reproduce the experiments](../experiments/bundles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
