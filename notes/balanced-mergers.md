# When must the two halves meet?

**EE-297 · Particle dynamics and trees**

> **Let n = 2^r with r ≥ 1. Place unit masses at 0,…,n−1 with velocities 0,…,n−1 in some order. They stick on contact and conserve momentum. Require each aligned block of 2^j consecutive masses, starting at a multiple of 2^j, to form by merging its two halves strictly after both have formed. Disjoint mergers may coincide in time. Is a final time at most 1+C/n always attainable for one absolute C?**

## A balanced sprint

Take the particles from [EE-201](hurry-to-merge.md) and prescribe the perfectly balanced shape suggested by the [ordered tree problems](rotate-optima.md). A leaf is present at time zero. At each internal node let its halves have size $s$, and let $D$ be the sum of left velocities minus the sum of right velocities. Their centers start $s$ units apart and close at rate $D/s$, giving the meeting time $s^2/D$ when $D>0$.

A child's meeting precedes its parent's precisely when four times the child's difference exceeds the parent's. These comparisons suffice. Run each half in isolation until the proposed meeting. The right edge of the left half has nondecreasing velocity, while the left edge of the right half has nonincreasing velocity. Hence their separation is concave, starts positive and ends at zero. No earlier encounter crosses the cut.

## A search over sets

For each subset of velocities store the largest feasible $D$. Try all equal splits, putting the greater sum on the left. If even the fastest child is too slow, discard the split. For sixteen particles an optimal leaf order is

```text
15 13 14 9   12 8 11 5   10 4 7 3   6 1 2 0
```

The two halves have sums 87 and 33, giving $64/54=32/27$.

## Further reading

[Inelastic Particle Clusters from Cumulative Momenta](https://arxiv.org/abs/2109.06406) develops the momentum description of sticky particles.

[Lean statements and supporting proofs](../Crossroads/Hierarchy.lean) · [Reproduce the experiments](../experiments/crossroads.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
