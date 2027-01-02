# When does every degree elevation help?

**EE-575 · Polynomial positivity**

> **For even k ≥ 8 let B(k,n) be minus the minimum coefficient of (1−2x)ᵏ in the degree n basis binom(n,i)xⁱ(1−x)ⁿ⁻ⁱ. Whenever n ≥ 3k, is B(k,n+1) strictly smaller than B(k,n)?**

## A tie is required

Write $b_i$ for the old coefficients. At index $i$ in degree $n+1$, the new coefficient is

$$\frac{i}{n+1} b_{i-1} + \frac{n+1-i}{n+1} b_i$$

with endpoints unchanged. The endpoints equal one, and some coefficient must be negative since the polynomial vanishes inside the interval. So a plateau is equivalent to adjacent global minima.

## From powers to integer arithmetic

Expanding $((1-x)-x)^k$ and elevating by $((1-x)+x)^{n-k}$ shows that $\binom nk b_i$ equals

$$[z^k]\,(1-z)^i(1+z)^{n-i}.$$

A first difference replaces this by $-2[z^{k-1}]\,(1-z)^i(1+z)^{n-i-1}$. Its vanishing explains the link to integral zeros. At $(k,n)=(8,23)$ the tie is at indices three and four. At $(6,68)$ a tie still occurs far beyond the proposed cutoff, which is why the exponent restriction matters.

The Lean recurrence computes the coefficient of $z^k$ multiplied by $k!$. The experiment recurs in the grid index instead and cross-checks small cases by expansion.

## Further reading

[Integral zeroes of Krawtchouk polynomials](https://bura.brunel.ac.uk/handle/2438/7495) discusses integral zeros. Only those producing adjacent global minima can obstruct strict improvement here.

[Bernstein Polynomial](https://mathworld.wolfram.com/BernsteinPolynomial.html) describes the basis and its degree recurrence.

[Lean statements and supporting proofs](../Bernstein/Flat.lean) · [Reproduce the experiments](../experiments/bernstein.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
