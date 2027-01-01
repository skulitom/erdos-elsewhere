# The information lost in reflection

**EE-383 · Inverse topology**

> **Use n ≥ 5 labeled bars of positive integer lengths with odd total, marking one longest bar shorter than all others combined. Let a_j count sets of j other bars whose lengths together with the marked bar total less than half the perimeter. Write b_j = a_j + a_(n−3−j) for 0 ≤ j ≤ n−3. For arbitrarily large n, can a single vector b arise from at least 2^(n/4) distinct vectors a?**

## Three different six-bar profiles

| Lengths with marked bar last | $a$ | $b$ |
|---|---|---|
| 1,1,1,1,1,2 | 1,5,0,0 | 1,5,5,1 |
| 1,1,2,2,3,4 | 1,4,1,0 | 1,5,5,1 |
| 1,2,2,4,4,6 | 1,3,2,0 | 1,5,5,1 |

Each lost admissible singleton is offset by one more admissible pair. All three [spaces of shapes](linkage-budget.md) have the same ranks. Having equal ranks alone makes no claim that the spaces are homeomorphic.

## A realization problem

As a linear operation, adding the reverse simply discards the antisymmetric part of the vector. But the admissible sets form a downward-closed family cut out by one system of weights. The question is how many different antisymmetric parts that restriction permits at once.

## Further reading

[Farber and Schütz, Homology of planar polygon spaces](https://arxiv.org/abs/math/0609140) gives the short-set formula in Theorem 1.

[Lean statements and supporting proofs](../Linkages/Profiles.lean) · [Reproduce the experiments](../experiments/linkages.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
