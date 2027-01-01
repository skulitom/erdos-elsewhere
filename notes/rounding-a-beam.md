# How much does integrality cost?

**EE-280 · Discrete elasticity**

> **An integer profile h vanishes outside 1,…,n−1. Its area is the sum of its heights and its energy is the sum of (h(i−1)−2h(i)+h(i+1))² for 0 ≤ i ≤ n. For every n ≥ 2 and integer A ≥ 0 put D = binom(n+3,5). Can one find a nonnegative profile of area A and energy at most 6A²/D + max(7, (n+1)/4)?**

## The real benchmark

Set $q_i=\binom{i+1}{2}\binom{n-i+1}{2}$ on the interior and zero elsewhere. Its sum is $D$ by counting five-element subsets according to their middle element. Its fourth difference on the interior is six, using two zeros at each end. Write $c$ for the second-difference operator. Then $\langle c(q),c(h)\rangle=6A$ by collecting coefficients. Thus energy at fixed area splits into $6A^2/D$ plus the sum of squared errors from the target bends of $Aq/D$.

## Two obstructions

Area one forces a single unit spike. At the other extreme take $n=7$ and $A=126$. All eight target bends are half-integers. The profile $11,23,30,30,22,10$ misses each by exactly half. More generally $c_i(q)=3i^2-3ni+n(n-1)/2$ is odd throughout when $n$ is three modulo four. At area $D/2$ this costs at least $(n+1)/4$ in rounding error.

At first the area-one cost $6-6/D$ appears to control the small spans. But at span eleven and area 139 the minimum energy is 64. The excess $64-6(139)^2/2002=6101/1001$ is already above six. This is why the question allows seven.

## A finite search for each span

Divide $q$ by the gcd of its entries. Adding this nonnegative integral profile shifts the area by its sum and preserves the residual error. So a single period of areas suffices to verify the upper bound at any fixed span. The search works with the scaled bends $Dc_i(h)-Ac_i(q)$ and an integer budget on their squared norm.

## Further reading

[Pinning and wetting transition for (1+1)-dimensional fields with Laplacian interaction](https://arxiv.org/abs/math/0703434) studies a probabilistic model using second differences and a wall. Here the heights are integers and we optimize a deterministic energy.

[Lean statements and supporting proofs](../Beams/Rounding.lean) · [Reproduce the experiments](../experiments/beams.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
