# How many noise regimes?

**EE-444 · Parametric optimization**

> **Use signs xᵢ = ±1 at times i = 0,…,n−1. Put V(q) = ∑ᵢⱼ xᵢxⱼ q^|i−j|. Restrict to ∑ iʲxᵢ = 0 for j = 0,1,2,3. Call a distinct polynomial V a winner if it is strictly below every other distinct feasible polynomial at some 0 < q < 1. Can a single length n have arbitrarily many winners as n varies?**

## A sweep with three winners

Take $n=40$, fix the first sign to A, and test $q=j/100$ for $1\le j\le99$. In order of increasing correlation the winning words are

```text
ABABABABBABBABAABABAABABAABABBABBABABABA
ABABBABABABABAABABABABABBAABBABABAABBAAB
ABABBAABBABABABABAABBAABABABABABBAABBABA
```

The first wins at $j=1,\ldots,32$, the second at $33,\ldots,64$ and the third at $65,\ldots,99$. The middle curve is also realized after reversing time and swapping signs if needed. Exact comparisons at these points say nothing about where between samples a crossing occurs.

## The search

Index the times by odd integers centered on zero. Meet the left and right halves by their first four signed moments. The even moments must cancel under reflection and the odd moments must agree. For each matched pair compute the lag vector $c_d=\sum_i x_i x_{i+d}$. Then

$$ V(q)=n+2\sum_{d=1}^{n-1} c_d q^d. $$

Clearing a common denominator allows integer comparisons even near $q=1$.

## Further reading

[Removal of zero-point drift from AB data and the statistical cost](https://iopscience.iop.org/article/10.1088/0957-0233/21/11/115104) studies drift removal in alternating measurements.

[Finding optimal designs in the presence of trends](https://www.sciencedirect.com/science/article/pii/S0378375802002112) discusses experimental designs with trend constraints.

[Lean statements and supporting proofs](../Switches/Crossings.lean) · [Reproduce the experiments](../experiments/switches.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
