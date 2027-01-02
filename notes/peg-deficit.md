# The missing half of a row

**EE-462 · Discrete heat flow**

> **From one top bin drop t balls through n rows of pegs. A ball at bin j goes to j or j+1 on the next row. Each peg alternates between those directions, first sending to j+1. Over 0 ≤ t < 2ⁿ and all initial segments of the final bins, maximize the expected count for independent fair turns minus the actual count. Call the maximum D(n). Is n/2 − D(n) of order √(n log n)?**

## Why subtract from half the depth?

Let $A(r,j)$ count balls strictly to the left of bin $j$, numbering bins from zero. It satisfies

$$A(r+1,j+1)=\lfloor (A(r,j)+A(r,j+1))/2\rfloor.$$

Independent turns give the same averaging rule without the floor. One update can therefore increase the largest discrepancy by at most $1/2$. With $2^n$ balls the averaging is exact through depth $n$, explaining both the reference count in Lean and the period of the error in $t$.

## A way to approach the bound

Suppose $t=\lfloor n/2\rfloor$ balls have already spread into the rightmost bins as in [EE-461](peg-train.md). Cut a little to the right of center. The actual count costs about the distance moved, while the remaining binomial tail costs $t$ times its probability. A displacement on the scale $\sqrt{n\log n}$ can make both costs small compared with $n$. The difficult direction is a uniform gap for **all** populations, even those far larger than $n$.

## Further reading

[Deterministic Random Walks on the Integers](https://arxiv.org/abs/math/0602300) studies discrepancy for rotors on the line. Here the levels use fresh pegs, with a single source at the top.

[Lean statements and supporting proofs](../Pegs/Deficit.lean) · [Reproduce the experiments](../experiments/pegs.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
