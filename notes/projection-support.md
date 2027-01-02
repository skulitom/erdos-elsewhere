# How many readings are indispensable?

**EE-475 · Finite dimensional analysis**

> **On nodes 0,…,n a real matrix must send every data vector to samples of a polynomial of degree at most two and fix every such sample vector. Write L(n) for the smallest possible maximum absolute row sum (sum of absolute entries). Is there a constant c > 0 such that for every n ≥ 2 every optimal matrix has at least cn nonzero columns?**

## Three and beyond

Any two sites $a,b$ miss the nonzero quadratic $(x-a)(x-b)$. As soon as there is a third site, this prevents a two-column rule from reproducing all quadratics. On the other hand three columns suffice if amplification is unrestricted.

A nonzero column is itself a sampled quadratic, so it can vanish at at most two distinct output sites. Counting nonzeros inside just one row can therefore slightly understate the number of inputs that matter.

## Why certificates do not answer this automatically

The matrices in [EE-473](projection-parity.md) certify the objective value. They give upper bounds on the smallest support of an optimizer. Another matrix with the same norm may use fewer sites. A route to a lower bound would use equality in the dual certificate to restrict where **any** optimal column can change sign.

## Further reading

[Determining Projection Constants of Univariate Polynomial Spaces](https://arxiv.org/abs/1801.04205) studies polynomial projection constants on an interval through optimization. Here the domain and output norms are on finite sets.

[Lean statements and supporting proofs](../Projections/Support.lean) · [Reproduce the experiments](../experiments/projections.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
