# How late can the front arrive?

**EE-358 · Propagation bounds**

> **At 0,…,n−1 place point masses of 1 or 3 on a line. Only the leftmost moves initially, rightward at speed one. Use perfectly elastic impacts. Consider runs that finish with nondecreasing velocities without any triple contact, counting simultaneous disjoint impacts separately. For n ≥ 2, does the first impact involving the last particle always occur by time n√n?**

## A slow front

The chain 131333 first reaches its far end at $29/3$. The initial 1 strikes a 3 at time one. The new moving 3 has speed $1/2$ and reaches the next 1 at time three. The first four new sites are reached at times $1,3,13/3,7$. The last waiting interval is $8/3$.

Multiplying the transmission factors across interfaces predicts the speed of an undisturbed pulse. In a longer chain a reflected pulse can catch up. The [event simulation](impact-count.md) keeps all the moving lines, including those behind the front.

## A center-of-mass deadline

Let $m_i$ denote mass at initial coordinate $i$. At first arrival no particle has yet traveled to the right of $n-1$. Total momentum is $m_0$ and thus

$$ m_0 t\le \sum_{i=0}^{n-1}m_i(n-1-i)\le3n(n-1)/2. $$

This quadratic bound leaves a power of $n$ to save. The question restricts to runs without any triple, including after the first arrival.

## Further reading

[A Billiard-Theoretic Approach to Elementary 1d Elastic Collisions](https://arxiv.org/abs/physics/0402048) describes the geometry of one-dimensional elastic collisions.

[Lean statements and supporting proofs](../Impacts/Arrival.lean) · [Reproduce the experiments](../experiments/impacts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
