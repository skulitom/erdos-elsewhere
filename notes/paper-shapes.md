# Two paper cutouts

**EE-029 · Convex polyominoes**

> **Two n by n pictures each have one nonempty interval of black cells in every row and column. In each picture consecutive rows share at least one black column. The pictures agree in their black counts on every row, column and diagonal of both slopes. Can they differ on more than half the board?**

## A switch you can enlarge

The dots are white. Read each scan with the board held fixed.

```text
..#.      .#..
###.      .###
.###      ###.
.#..      ..#.
```

Lean checks that both shapes satisfy the interval and overlap conditions, the four scans agree, and eight pixels change. Replacing every pixel by a $k$ by $k$ block preserves all three properties. On a diagonal, each block contributes a triangular profile shifted by $k$ times the original diagonal index. Blocks on the same original diagonal contribute identical profiles. The changed area becomes $8k^2$ out of $16k^2$.

## Searching without drawing every picture

Enumerate row intervals from the top. A column that has already appeared but was absent in the preceding row cannot return. Require an overlap with the previous row, then at the last row check that every column has appeared. This enumerates exactly the allowed pictures.

| Side | Pictures | Distinct unordered pairs with the same four scans | Largest difference |
| ---: | ---: | ---: | ---: |
| 3 | 68 | 0 | 0 |
| 4 | 1,110 | 1 | 8 |
| 5 | 19,010 | 16 | 8 |
| 6 | 329,126 | 52 | 16 |

A useful reduction is that the difference in one row of common length $l$ is twice the smaller of $l$ and the distance between the two left endpoints. Total disagreement is even by the identity relating the areas and their common part, also checked below in Lean.

## Further reading

[Ambiguous reconstructions of hv-convex polyominoes](https://www.sciencedirect.com/science/article/pii/S0012365X20301849) examines ambiguities under horizontal and vertical projections. The extra two diagonal records here agree line by line.

[Lean statements and supporting proofs](../Shadows/Convex.lean) · [Reproduce the experiments](../experiments/shadows.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
