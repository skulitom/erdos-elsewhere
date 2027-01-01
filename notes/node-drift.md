# One new sample location

**EE-353 · Discrete approximation**

> **For d+1 distinct nodes in {0,…,n}, their cost is the sum over nodes x of the reciprocal of the product of distances from x to all other nodes. Fix 1 ≤ d ≤ n. As the grid grows from 0,…,n to 0,…,n+1, must every minimizing choice on the new grid be obtained from every old minimizer by moving each ranked node zero or one place right?**

## Why this cost

Interpolating values $f(x_i)$ at increasing nodes gives the leading coefficient

$$ \sum_i \frac{f(x_i)}{\prod_{j\ne i}(x_i-x_j)}. $$

Perturbations bounded by one can therefore change the coefficient by exactly the stated cost in the worst case. Alternating signs realize this error.

If a degree-$d$ polynomial bounded by one on the **whole grid** takes values $(-1)^{d-i}$ at our nodes, its leading coefficient equals their cost. Every other sample must pay at least this much. Moreover every other optimum must choose those same alternating signs from grid points where the bound is attained. The experiment uses this certificate to recover all ties.

## Across three grids

For degree four, at $n=16$ the optimum is $(0,2,8,14,16)$. At 17 each interior node may independently stay or advance by one while the last node advances. At 18 the optimum is $(0,3,9,15,18)$. The respective costs are $1/504,1/630,1/810$.

Lean multiplies the cost by $n!$. For a node $x$, its left distances are distinct members of $1,\ldots,x$ and the right ones are distinct members of $1,\ldots,n-x$. Thus the product divides $x!(n-x)!$, which divides $n!$.

## Further reading

[NIST DLMF, Approximation Techniques](https://dlmf.nist.gov/3.11) gives background on minimax approximation and Chebyshev polynomials.

[Lean statements and supporting proofs](../Nodes/Drift.lean) · [Reproduce the experiments](../experiments/nodes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
