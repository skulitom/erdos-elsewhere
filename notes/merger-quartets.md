# Can four tell the whole story?

**EE-479 · Random partitions**

> **Each of m labels independently chooses one of a boxes uniformly. Each box then independently chooses one of b bins uniformly, carrying all its labels together. All choices are independent. Compare orders (a,b) = (n,2n) and (2n,n). Fix C > 0. Uniformly over m ≥ 1 with m⁴ ≤ Cn³, does the total variation distance between the two laws of the final unlabelled-bin partition of the labels differ by o(1) from that between the laws of the number of groups of size exactly four as n grows?**

## Forget the names of the bins

Two labels are related precisely when they reach the same bin. The full observation is this relation on the $m$ input labels. By exchangeability every set partition with the same list of block sizes has the same probability. Thus a histogram suffices for computing the full total variation distance, the largest gap in the probability of an event.

## Why four?

The first order-sensitive collision involves four particular labels. Its probability has leading term $49/(8n^3)$ for the smaller-first order and $47/(8n^3)$ for the reverse. These come from the four ways to count distinct intermediate boxes, using Stirling numbers $1,7,6,1$. With $m^4$ comparable to $n^3$ there should be only order one such collisions. Groups of five or more are rarer still.

It remains possible that many slightly perturbed pairs or triples provide additional information. The target says that every test on the relation can be matched, up to a vanishing error in its probability gap, by some event on the number of four-element blocks.

## Further reading

[Local limit theorems for finite and infinite urn models](https://arxiv.org/abs/math/0604397) studies distributions of occupancy counts. Here an intermediate allocation forces some labels to travel together.

[Lean statements and supporting proofs](../Mergers/Quartets.lean) · [Reproduce the experiments](../experiments/mergers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
