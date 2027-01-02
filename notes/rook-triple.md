# Three shadows of one placement

**EE-448 · Multidimensional discrepancy**

> **Place n marks in a cyclic n by n by n array so each value of each coordinate is used once. In each coordinate plane measure the largest empty rectangle of consecutive rows and columns by its number of cells, allowing wraparound. Are there infinitely many n for which all three projections simultaneously attain the best possible value for a planar permutation of size n?**

## The third permutation

Label the points by their first coordinate. Let $p$ and $q$ give the second and third coordinates in that order. Then the third projection is the permutation $t$ specified by $t(p(i))=q(i)$.

At size seven take $p(i)=2i$ and $q(i)=4i$ modulo seven. Then $t=p$. Each planar area is eight. At size eight there are only two normalized optimizers, with steps 3 and 5. Taking a quotient of those steps yields 1 or 7, neither optimal.

## A search among minimizers

Translation allows the point at first coordinate zero to have both other coordinates zero as well. Enumerate the planar minimizers in that normalization, then try pairs and check whether the forced third permutation is in the same list.

## Further reading

[Fibonacci lattices have minimal dispersion on the two-dimensional torus](https://arxiv.org/abs/1905.03856) studies the continuous torus, where boundaries need a different area convention.

[Lean statements and supporting proofs](../Rooks/Triple.lean) · [Reproduce the experiments](../experiments/rooks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
