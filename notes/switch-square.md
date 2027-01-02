# A quarter, a half, a quarter

**EE-442 · Time series design**

> **Use signs xᵢ = ±1 at times i = 0,…,n−1. Put V(q) = ∑ᵢⱼ xᵢxⱼ q^|i−j|. For n = 8m, m ≥ 1, require ∑ iʲxᵢ = 0 for j = 0,1,2. At every 0 < q < 1 does a minimum occur at m copies of +−, then 2m copies of −+, then m copies of +−?**

## A second layer of cancellation

Write an opposite pair as $(u_j,-u_j)$ at times $2j,2j+1$. Its contributions to the linear and quadratic moments are $-u_j$ and $-(4j+1)u_j$. Thus among paired schedules the new condition says exactly that the orientation sequence cancels a linear drift.

The orientation word $+^m-^{2m}+^m$ has both the required count and the required center of mass. At sixteen readings this gives `ABABBABABABAABAB`.

## Competing objectives

At small $q$ the first lag dominates, rewarding switches. For $q$ close to one, accumulated partial sums can matter more than a single local repeat. The experiment compares integers after clearing all denominators at a handful of rational values, leaving all the intervening values as part of the question.

## Further reading

[Removal of zero-point drift from AB data and the statistical cost](https://iopscience.iop.org/article/10.1088/0957-0233/21/11/115104) studies drift removal in alternating measurements.

[Finding optimal designs in the presence of trends](https://www.sciencedirect.com/science/article/pii/S0378375802002112) discusses experimental designs with trend constraints.

[Lean statements and supporting proofs](../Switches/Square.lean) · [Reproduce the experiments](../experiments/switches.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
