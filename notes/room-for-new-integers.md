# Room for new integers

**EE-218 · Distinct determinants**

> **Begin with (1,0),(0,1) and insert sums between consecutive vectors until there are n vectors. For every n ≥ 3 can one make at least n(n−1)/2 − C n log₂ n distinct absolute determinants of unordered pairs, for an absolute C?**

## Big entries can repeat

Use the [row and pair weights](identical-frieze-bags.md). Every insertion adds two ones, leaving the original one in place. New weights to nonparents are sums of two positive integers and hence at least two. Thus there are exactly $2n-3$ copies of one, already losing $2n-4$ places to repetition.

Large weights alone do not solve the problem. When the same insertion pattern repeats, translated pieces of the pattern can reproduce the same determinant. The Fibonacci example below has maximum entry 13 and only six distinct weights. A smaller maximum can leave room for more distinct values.

| Gap choices | Distinct weights at eight vertices |
| --- | --- |
| 0 1 2 2 3 3 | 1, 2, 3, 5, 8, 13 |
| 0 1 2 3 3 4 | 1, 2, 3, 4, 5, 7, 8, 11 |

## Why leave room for a logarithm?

In a strip of triangles, weights associated with two vertices close along the strip have little room to vary. Ignoring pairs with separation at most a constant times $\log n$ would cost order $n\log n$ pairs. Can the others be made almost all different? Lean uses the length of the binary expansion of $n$, equivalent to the stated logarithm up to a constant factor.

## Further reading

[Subpolygons in Conway–Coxeter frieze patterns](https://arxiv.org/abs/2003.14208) uses weights on polygon edges and diagonals satisfying Ptolemy relations.

[Lean statements and supporting proofs](../Friezes/Variety.lean) · [Reproduce the experiments](../experiments/friezes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
