# The missing totals

**EE-219 · Extremal frieze patterns**

> **Insert sums between consecutive vectors starting from (1,0),(0,1). When there are n ≥ 6 vectors let S be the sum of all absolute determinants of unordered pairs. With F₀ = 0, F₁ = 1, must S equal F_(n+3)−n−2 or be at most F_(n+3)−F_(n−3)−n−1?**

## A missing band

Use the [insertion convention](identical-frieze-bags.md). For eight vertices we can make sums 79 and 75 but the intermediate integers never appear. The proposed gap is about six per cent of the larger total for long rows.

| Vertices | Highest | Next | Difference |
| ---: | ---: | ---: | ---: |
| 6 | 26 | 25 | 1 |
| 7 | 46 | 44 | 2 |
| 8 | 79 | 75 | 4 |
| 9 | 133 | 126 | 7 |
| 10 | 221 | 209 | 12 |
| 11 | 364 | 344 | 20 |
| 12 | 596 | 563 | 33 |
| 13 | 972 | 918 | 54 |

## Achieving the top number

Begin with the first insertion. Make the second next to an endpoint. From then on insert between the two most recently created vertices. They remain neighbors, with gap indices $0,1,2,2,3,3,4,4,\ldots$ from the start.

Call the sum of all weights incident with a vertex its load. An insertion adds the two parent loads to the total. Each parent gains one. Hence the gains, starting at 2 and 4, satisfy $g_{k+2}=g_{k+1}+g_k+1$. This gives $g_k=F_{k+3}-1$ for $k$ starting at 1. Summing from the original total of one gives $F_{n+3}-n-2$. Can a deviation from this construction lose fewer than $F_{n-3}-1$ without tying?

## Further reading

[Subpolygons in Conway–Coxeter frieze patterns](https://arxiv.org/abs/2003.14208) uses weights on polygon edges and diagonals satisfying Ptolemy relations.

[Lean statements and supporting proofs](../Friezes/Strips.lean) · [Reproduce the experiments](../experiments/friezes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
