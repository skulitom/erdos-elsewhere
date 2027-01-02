# One reversal at the midpoint

**EE-441 · Experimental design**

> **Use signs xᵢ = ±1 at times i = 0,…,n−1. Put V(q) = ∑ᵢⱼ xᵢxⱼ q^|i−j|. For n = 4m, m ≥ 1, require ∑ xᵢ = ∑ i xᵢ = 0. For every 0 < q < 1 is the unique minimizer up to global sign the alternating pairs +− repeated m times followed by −+ repeated m times?**

## A comparison with memory

Take two settings A and B and subtract the readings at B from those at A. Write the choice as $+1$ or $-1$. If the instrument adds $a+bi$ to reading $i$, the two zero moments remove this error exactly. For noise with covariance $q^{|i-j|}$ the variance of the signed sum is $V(q)$.

At eight readings the candidate is `ABABBABA`. It changes setting six times, missing just the central switch.

## A local calculation

Restrict to adjacent pairs of opposite signs. Pairs starting with signs $u$ and $v$ at separation $2j$ contribute, in one direction, $-uv\,q^{2j-1}(1-q)^2$. Nearby pairs prefer the same orientation. The linear moment condition requires equally many pairs of the two orientations. This suggests two long blocks. The question includes designs that cannot even be split into opposite pairs.

## Further reading

[Removal of zero-point drift from AB data and the statistical cost](https://iopscience.iop.org/article/10.1088/0957-0233/21/11/115104) studies drift removal in alternating measurements.

[Finding optimal designs in the presence of trends](https://www.sciencedirect.com/science/article/pii/S0378375802002112) discusses experimental designs with trend constraints.

[Lean statements and supporting proofs](../Switches/Linear.lean) · [Reproduce the experiments](../experiments/switches.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
