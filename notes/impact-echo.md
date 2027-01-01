# How often can the final mass be hit?

**EE-360 · Elastic scattering**

> **At 0,…,n−1 place point masses of 1 or 3 on a line. Only the leftmost moves initially, rightward at speed one. Use perfectly elastic impacts. Consider runs that finish with nondecreasing velocities without any triple contact, counting simultaneous disjoint impacts separately. For every positive k, is there some n and mass order in which the last particle is struck at least k times?**

## One end of the chain

The last particle has no neighbor to its right. Every time it is hit, its velocity strictly increases. In the word 313 the particle at the right is struck at $5/3$ and $13/3$. The speeds immediately after these events are $3/4$ and $15/16$.

There is a marked gap between this example and the first word with three terminal impacts. The search uses [exact line intersections](impact-count.md).

| Word | Successive terminal impact times |
|---|---|
| 311311313 | $227/27,\ 355/27,\ 523/27$ |
| 31131331133 | $347/27,\ 3187/243,\ 1471/63,\ 9331/243$ |

## A bound that does not count

Energy conservation limits the last speed to $\sqrt{m_0/m_{n-1}}$. It gives no uniform positive lower bound on each increment. Any construction with many hits has to arrange successively faster arrivals while fitting all the increments into this fixed speed budget.

## Further reading

[A Billiard-Theoretic Approach to Elementary 1d Elastic Collisions](https://arxiv.org/abs/physics/0402048) describes the geometry of one-dimensional elastic collisions.

[Lean statements and supporting proofs](../Impacts/Echo.lean) · [Reproduce the experiments](../experiments/impacts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
