# Do the team counts have only real zeros?

**EE-516 · Matching polynomials**

> **In a rooted full binary tree, four leaves form a team if their lowest common ancestor splits them two on each side. Let cₖ be the number of unordered collections of k pairwise leaf-disjoint teams, with c₀ = 1. Does the polynomial ∑ cₖxᵏ always factor into real linear factors 1+wx with w > 0, allowing an empty product?**

## A way to sample independent coins

Choose a packing uniformly, including the empty one. If the proposed factorization holds, its size has the same distribution as the number of successes in independent coin tosses, one for each factor, with success probabilities $w/(1+w)$. Divide the polynomial by its value at one to see this.

The balanced eight-leaf example of [EE-515](quartet-teams.md) has polynomial $1+38x+19x^2$. Its two weights are $19\pm\sqrt{342}$. A three against five split can instead give $1+33x$, a single coin.

## Why a root check is useful here

For arbitrary four-element sets the assertion fails. Take three disjoint sets and a fourth meeting all three. The only pairs and triples come from the original three. The polynomial is $(1+x)^3+x$, whose derivative is everywhere positive on the real line. A real cubic with strictly positive derivative has only one real zero. A proof would have to exploit the particular family of teams.

The experiment retains each distinct coefficient list once per leaf count. The recurrence in [EE-515](quartet-teams.md) depends on nothing else. For each nonconstant polynomial it starts with the polynomial and its derivative and repeatedly takes the negative remainder, scaling by positive constants. Full degree descent with positive leading terms all the way to a constant certifies as many real zeros as the degree by Sturm's theorem. Positive coefficients exclude nonnegative zeros. The larger random samples use uniformly chosen root split sizes at each node.

## Further reading

[Stable multivariate generalizations of matching polynomials](https://arxiv.org/abs/1905.02264) studies stability in the graph setting. Here the edges are four-element sets.

[Decks of rooted binary trees](https://arxiv.org/abs/2311.02255) considers information carried by induced leaf samples.

[Lean statements and supporting proofs](../Quartets/Roots.lean) · [Reproduce the experiments](../experiments/quartets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
