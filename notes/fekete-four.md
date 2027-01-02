# Four sites and a square test

**EE-555 · Diophantine approximation**

> **Choose four distinct integers from 0 through n, n ≥ 3, to maximize the product of their six pairwise distances. Are there exactly three maximizing subsets if and only if 5n²−4 is a perfect square?**

## An exchange at the symmetric design

The endpoints must be present. Start with $0,a,n-a,n$ and move $a$ to $a+1$ while holding the other three sites fixed. After cancelling distances between stationary sites, the difference is

$$(a+1)(n-a-1)(n-2a-1)-a(n-a)(n-2a)$$
$$=5a^2+(4-5n)a+(n-1)^2.$$

As a quadratic in $a$ this has discriminant $5n^2-4$. An outward step leads to the same discriminant. If one exchange ties the original, reflection supplies a third candidate.

## From a local equation to a global maximum

At $n=13$ the two inner sites can be $(3,9),(4,9),(4,10)$. The equation $z^2-5n^2=-4$ also propagates from $(n,z)$ to $((3n+z)/2,(5n+3z)/2)$. The entries have the same parity, so the halves are integral.

A complete argument needs to show that the appropriate exchange gives a global optimum and that no other type of three-way tie is possible. The search uses the adjacent-grid comparison in [EE-553](fekete-ties.md), independently of the square test.

## Further reading

[Geometric Weakly Admissible Meshes, Discrete Least Squares Approximations and Approximate Fekete Points](https://arxiv.org/abs/0902.0215) discusses Vandermonde maximization as a way of choosing interpolation sites. Here ties lead to an integer equation.

[Lean statements and supporting proofs](../Fekete/Four.lean) · [Reproduce the experiments](../experiments/fekete.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
