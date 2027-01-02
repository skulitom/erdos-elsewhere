# The price in missed switches

**EE-443 · Combinatorial design**

> **Take a nonempty sign word x₀,…,xₙ₋₁ with ∑ iʲxᵢ = 0 for j = 0,1,2,3. Must at least five of the n−1 neighboring pairs be equal?**

## Count what failed to cancel

Write $F(z)=\sum_{i=0}^{n-1}x_i z^i$. The moment conditions give a root of multiplicity at least four at 1. Multiplying by $1+z$ preserves that multiplicity and wipes out the coefficients at all internal switches. What remains consists of the two endpoints of size 1 and one coefficient of magnitude 2 per repeat.

For example, `ABBABAABBAABABBA` has equal neighbors at the five boundaries 2, 6, 8, 10 and 14, counting from one.

## Why four is a delicate case

The sparse polynomial must satisfy four signed power-sum equations. A plain count of nonzero monomials does not suffice to rule out six terms. The signs of the middle coefficients depend on their positions and on the number of earlier repeats. The experiment enumerates these short lists of positions directly, bypassing the exponential space of all words.

## Further reading

[Removal of zero-point drift from AB data and the statistical cost](https://iopscience.iop.org/article/10.1088/0957-0233/21/11/115104) studies drift removal in alternating measurements.

[Finding optimal designs in the presence of trends](https://www.sciencedirect.com/science/article/pii/S0378375802002112) discusses experimental designs with trend constraints.

[Lean statements and supporting proofs](../Switches/Repeats.lean) · [Reproduce the experiments](../experiments/switches.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
