# Everyone meets on camera

**EE-165 · Integer divided differences**

> **Runners with speeds 0 through n−1 start at integer positions on a line. Each pair meets at an integer time from 0 through 2n−4, and no three meet together. For n ≥ 3 must the initial positions of consecutive runners, slower minus faster, have differences 0,2,…,2n−4 in that order or reversed?**

## Read a film as a list of gaps

Runner $i$ occupies $b_i+it$ at time $t$. Write $g_i=b_i-b_{i+1}$. Adjacent runners meet at $g_i$, so the gaps must be integers in the permitted window. For $i<j$ the crossing time is

$$\frac{b_i-b_j}{j-i}=\frac{g_i+\cdots+g_{j-1}}{j-i}.$$

Every contiguous block must have an integer mean. Two different blocks ending at the same position cannot have the same mean, since the three corresponding runners would coincide. These tests suffice. Any forbidden triple has a largest index, so it appears in this check.

## Start with a parabola

Use $b_i=-i(i-1)$. Runner $i$ meets $j$ at $i+j-1$. The first meeting has time 0 and the last $2n-4$. At a fixed time each runner has at most one partner.

The first two constraints beyond single gaps already bite. Consecutive gaps must have the same parity because their average is integral, and they must be different to avoid a triple. Thus a monotone list in this window has to be one of the two stated lists. The issue is whether a reversal of direction can survive all longer tests.

## Further reading

[Functions with integer-valued divided differences](https://arxiv.org/abs/2005.08833) studies integrality of divided differences under growth constraints. Here the domain is finite and we exclude triple collisions.

[Lean statements and supporting proofs](../Runners/Clock.lean) · [Reproduce the experiments](../experiments/runners.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
