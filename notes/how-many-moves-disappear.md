# How many moves can disappear?

**EE-294 · Circulant games**

> **A tournament matrix A has diagonal zero and opposite signs ±1 in each pair of off-diagonal positions. Call a probability vector p secure when Ap ≤ 0 entrywise. For odd n ≥ 5 suppose Aᵢⱼ depends only on j−i modulo n. Negate Aᵤᵥ and Aᵥᵤ for two distinct moves. Must every secure vector for the changed game have at least (2n−1)/3 positive coordinates?**

## Eleven choices become seven

Number the moves from zero to ten. Beat a rival if its forward distance is $1,2,3,4$ or $6$. Now let two beat zero. Use the weights

$$0,1,3,1,0,0,3,1,0,1,1.$$

They sum to eleven. Before division, the opposing scores are $-1,0,0,0,-1,-1,0,0,-3,0,0$. This attains the proposed threshold exactly. The weights show why a search restricted to [uniform replies](uniform-after-an-upset.md) would miss the example.

## Symmetries of the search

Choose one step from each pair $\{d,n-d\}$. Negating all labels lets us require step one, and translation puts the original winner of the reversed result at zero. The experiment solves each resulting game by a rational linear program and checks the signs of every score using integers.

## Further reading

[Computing Possible and Necessary Equilibrium Actions (and Bipartisan Set Winners)](https://arxiv.org/abs/2104.14317) examines how control over game entries can affect equilibrium actions.

[Lean statements and supporting proofs](../Equilibria/Cyclic.lean) · [Reproduce the experiments](../experiments/equilibria.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
