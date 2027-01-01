# A deep zero at one

**EE-120 · Littlewood polynomials**

> **Is there an absolute C such that for arbitrarily large d one can assign signs to 0 through 2^d−1 with every signed power sum of orders 0 through d−1 equal to zero, while the sign polynomial has squared magnitude at most C·2^d everywhere on the unit circle?**

## One natural solution to half the problem

Expand

$$ T_d(z)=\prod_{j=0}^{d-1}(1-z^{2^j}). $$

Unique binary expansion gives one coefficient per exponent, with sign determined by parity of the digit sum. The zero at one has multiplicity $d$. Applying $z\,d/dz$ fewer than $d$ times and evaluating at one yields the required signed power sums, counting $0^0=1$.

At a primitive cube root $\omega$, each $\omega^{2^j}$ is one of the two nontrivial cube roots. Every factor has squared magnitude three. The peak divided by the length is therefore at least $(3/2)^d$ in squared magnitude.

## A finite comparison

Split the positions in two equal parts and enumerate the vector of signed moments on each part. A full solution requires exactly opposite vectors. Keep multiplicities in this comparison, since different assignments can have the same moments.

For $d=1,\ldots,5$ the count including both global signs is two in every case. This small calculation does not establish uniqueness for larger exponents. The target allows any signing, including ones with no digit rule.

Lean encodes both constraints, proves how a product acquires a factor of three in squared magnitude and checks the moment cancellation for four coefficients.

## Further reading

[Polynomials with height 1 and prescribed vanishing at 1](https://www.cecm.sfu.ca/~pborwein/PAPERS/P153.pdf) studies the relation between degree and multiplicity at one.

[Flat Littlewood polynomials exist](https://annals.math.princeton.edu/2020/192-3/p06) gives two-sided control for a single signing at each degree.

[Lean statements and supporting proofs](../Keys/Moments.lean) · [Reproduce the experiments](../experiments/keys.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
