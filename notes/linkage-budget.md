# Fewest cycles with comparable bars

**EE-381 · Topology of linkages**

> **Use n ≥ 5 labeled bars of positive integer lengths with odd total, marking one longest bar shorter than all others combined. Let a_j count sets of j other bars whose lengths together with the marked bar total less than half the perimeter. Write b_j = a_j + a_(n−3−j) for 0 ≤ j ≤ n−3. If the longest length is at most twice the shortest, is the sum of the b_j minimized by all ones except one 2 for even n or two 2s for odd n?**

## Why count subsets?

Consider all closed planar polygons with the given labeled side lengths, allowing crossings. Identify translations and rotations, while keeping reflected shapes distinct unless a rotation and translation already relate them. Odd perimeter rules out a subset with exactly half the perimeter. In this setting the formula of Farber and Schütz below gives the Betti numbers $b_j$ of the space of shapes. The Lean question is about the explicit subset counts, using that formula as motivation.

The total is twice the number of short sets containing the marked bar. With five unit bars and a marked 2, just the empty selection and the five singletons work. Hence $a=(1,5,0,0)$ and $b=(1,5,5,1)$.

## Parity and comparison

With seven bars the proposed benchmark is five ones and two twos. Marking a 2 leaves one further 2. All six singletons work, and the ten pairs of ones work. The result is $b=(1,6,20,6,1)$. The question allows integer lengths of arbitrary size and asks for a minimum value, without asserting uniqueness.

## Further reading

[Farber and Schütz, Homology of planar polygon spaces](https://arxiv.org/abs/math/0609140) gives the short-set formula in Theorem 1.

[Lean statements and supporting proofs](../Linkages/Budget.lean) · [Reproduce the experiments](../experiments/linkages.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
