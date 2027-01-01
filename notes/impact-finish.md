# A very late last collision

**EE-359 · Billiard dynamics**

> **At 0,…,n−1 place point masses of 1 or 3 on a line. Only the leftmost moves initially, rightward at speed one. Use perfectly elastic impacts. Consider runs that finish with nondecreasing velocities without any triple contact, counting simultaneous disjoint impacts separately. Is there an absolute constant C > 1 such that every impact occurs by time C^n for all n ≥ 2?**

## A geometric clock

For the chain 31111111 the [front](impact-arrival.md) arrives at time 5, but the last collision occurs at 127. One way to see the powers of two is to let equal unit masses pass through each other, exchanging names. The heavy mass then meets stationary unit masses at successive integer positions. It leaves each one moving to the right faster than itself, and its own speed halves. Its last encounter occurs at

$$ 1+2+4+\cdots+2^{n-2}=2^{n-1}-1. $$

More complicated mass words can do much worse. The chain 313113 ends at 253, and 3311313131313 ends at $28998418/9$.

## What integer arithmetic buys

In the [line representation](impact-count.md) scaled by $2^k$ after $k$ events, an intercept of magnitude at most $M$ before a step becomes at most $4M$ in magnitude if all its neighbors obey the same bound. A nonzero scaled velocity difference has magnitude at least one. Thus the next impact occurs by $2(n-1)4^k$. Even a quadratic bound on event counts would leave an exponential in $n^2$ by this argument.

## Further reading

[A Billiard-Theoretic Approach to Elementary 1d Elastic Collisions](https://arxiv.org/abs/physics/0402048) describes the geometry of one-dimensional elastic collisions.

[Lean statements and supporting proofs](../Impacts/Finish.lean) · [Reproduce the experiments](../experiments/impacts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
