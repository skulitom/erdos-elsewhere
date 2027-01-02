# A lost edge and a longer walk

**EE-542 · Walk enumeration**

> **Let Q be the integer square {0,…,n−1}² with n ≥ 7. Form F by moving its four corners to (c−1,n), (c,n), (c+1,n), (c+2,n), where c = floor((n−1)/2). Let W(S,k) count all k-step nearest-neighbor walks on the square lattice staying entirely in S, with any start and repeated sites allowed. Is W(F,k) > W(Q,k) exactly for k ≥ 7 when n = 7 and exactly for k ≥ 4 when n ≥ 8?**

## A slow start

For side seven, subtract the square's count from the modified count at lengths one to nine. The differences are

$$-2,-4,-14,-26,-70,-26,182,2990,13754.$$

At side eight they begin $-2,-2,-4,30$. From side ten in the experiment the first three are $-2,-2,0$. The tie is why the question specifies a strict advantage.

## A comparison at all times

Each walk from a given site has probability $4^{-k}$. Dividing the counts by $n^2 4^k$ compares survival from uniform starts. Summing $4^{-k}W(S,k)$ from $k=0$ gives the total expected time in [EE-541](torsion-square.md).

A comparison of the largest eigenvalues could control very long walks for a fixed side. The short end only sees a bounded neighborhood of the changes. Is there a way to bridge those regimes that also respects the two parities of a lattice walk?

## Further reading

[Torsional rigidity in random walk spaces](https://arxiv.org/abs/2302.14351) relates heat content and torsional rigidity. These counts keep the walk length fixed.

[Lean statements and supporting proofs](../Torsion/Survive.lean) · [Reproduce the experiments](../experiments/torsion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
