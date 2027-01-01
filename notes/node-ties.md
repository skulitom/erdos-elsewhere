# Six readings in sixteen ways

**EE-354 · Polynomial extremal problems**

> **For d+1 distinct nodes in {0,…,n}, their cost is the sum over nodes x of the reciprocal of the product of distances from x to all other nodes. For every n ≥ d ≥ 6, are there strictly fewer than 2^(d−1) minimizing subsets?**

## A certificate you can evaluate

Center the grid at 34 and put

$$ P(u)=u^5-1445u^3+417244u,\qquad M=2827440. $$

On the integers from $-34$ to 34, $|P|\le M$. Here are the positions on the original grid where equality holds.

| Sign | − | + | − | + | − | + |
|---|---|---|---|---|---|---|
| Position | 0 | 6, 7 | 23, 24 | 44, 45 | 61, 62 | 68 |

The polynomial $P(x-34)/M$ has leading coefficient $1/M$. By the [interpolation argument](node-drift.md), selecting one point from each column is both necessary and sufficient for optimality. This gives $2^4$ choices.

## Why the threshold is natural

Each of the $d-1$ interior sign groups requires a reversal of direction of the sampled polynomial. The first differences form a polynomial of degree $d-1$. A plateau of length two uses one of its zeros. Full ties would thus force an entire row of integer zeros in the first difference, together with equal swing heights between turns.

## Further reading

[NIST DLMF, Approximation Techniques](https://dlmf.nist.gov/3.11) gives background on minimax approximation and Chebyshev polynomials.

[Lean statements and supporting proofs](../Nodes/Ties.lean) · [Reproduce the experiments](../experiments/nodes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
