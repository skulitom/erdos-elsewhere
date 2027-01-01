# Paying for displaced bends

**EE-278 · Quantitative stability**

> **For m ≥ 1 let h be a nonnegative integer profile vanishing outside 1,…,8m−2, with area A equal to its sum. Form its second differences c at 0,…,8m−1. Let d be the sum of absolute differences between c and the word consisting of m ones, 2m zeros, 2m minus ones, 2m zeros and m ones. If the sum of the squares of c is at most 4m, must 3md² ≤ 32(12m³−A)?**

## Moving the shoulders

Integrate the prescribed bends twice, starting at zero with slope zero. The result has area $12m^3$. For example, at $m=1$ the interior heights are $1,2,3,3,2,1$. A pair of neighboring entries swaps on each side of the central block of minus ones. Moving those two minus ones outward by one place costs $2m$ area and gives $d=4$.

## A second equality case

At $m=3$, keep the first two positive bends and shift the third one out of its block by one step. On the opposite end do the reflected move. Split the six negative bends in half and slide the two halves away from each other by three steps each. There are now 16 units of discrepancy and the area drops from 324 to 252, exactly using up the proposed allowance.

The identity $2A=\sum i^2 c_i$ from [EE-277](missing-beam-areas.md) lets one price the swaps directly. A proof must also deal with bends of magnitude two and profiles with no mirror symmetry.

## Further reading

[Pinning and wetting transition for (1+1)-dimensional fields with Laplacian interaction](https://arxiv.org/abs/math/0703434) studies a probabilistic model using second differences and a wall. Here the heights are integers and we optimize a deterministic energy.

[Lean statements and supporting proofs](../Beams/Stability.lean) · [Reproduce the experiments](../experiments/beams.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
