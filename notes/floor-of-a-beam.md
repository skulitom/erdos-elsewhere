# Can a beam do better below the floor?

**EE-279 · Unilateral constraints**

> **An integer profile h vanishes outside 1,…,n−1. Its area is the sum of its heights and its energy is the sum of (h(i−1)−2h(i)+h(i+1))² for 0 ≤ i ≤ n. For every n ≥ 2 and every such profile of nonnegative area, is there a nonnegative integer profile on the same span with exactly the same area and no greater energy?**

## A cheap crossing

Take the heights $-1,-1,0,1,1,1$. Their sum is one and their energy is six. Near the zero in the middle, the slope stays at one. Taking absolute values makes the path turn there, sending the energy up to ten. It also changes the area.

Yet a single unit of height with zeros elsewhere has the right area and costs six. No smaller energy buys area one. Indeed the bends must sum to zero and have zero first moment, so below six the only nonzero possibility has two positive unit bends and two negative ones at four distinct sites. The two pairs have the same midpoint. The absolute area is the product of the two different positive distances from the leftmost bend to the two inner bends.

## Looking for a counterexample

For each fixed budget compute a bit set of reachable areas. The signed calculation allows the height to go negative, with a bound from the remaining budget and distance to the endpoint. Compare the nonnegative bits with a separate run that forbids any descent below zero.

## Further reading

[Pinning and wetting transition for (1+1)-dimensional fields with Laplacian interaction](https://arxiv.org/abs/math/0703434) studies a probabilistic model using second differences and a wall. Here the heights are integers and we optimize a deterministic energy.

[Lean statements and supporting proofs](../Beams/Floor.lean) · [Reproduce the experiments](../experiments/beams.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
