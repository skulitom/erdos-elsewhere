# One exclusion breaks the silence

**EE-395 · Minimal obstructions to learning**

> **A board lists possible cells (i,j) with 0 ≤ i,j < n. Three observers see i, j and i+j respectively. Each round, remove simultaneously every cell identified by at least one observer given the remaining board. Call a nonempty board fragile if no cell goes in the first round, but excluding any one cell before play makes the rest clear completely. For n ≥ 3 must a fragile board have at most 4n−6 cells, with equality for infinitely many n?**

## Six possible worlds

```text
.##
#.#
##.
```

Every occupied row, column and sum contains two cells. Exclude $(0,1)$. At the next announcement the cells $(0,2),(1,0),(2,1)$ can all be identified. The other two disappear together on the following round.

Any permanently unresolved subboard prevents a larger board from clearing. Each of its cells keeps all three of its alternative explanations. Conversely, if a deletion leaves a board that never clears, its eventual nonempty remainder is permanently unresolved. This proves the minimality interpretation.

## One cell between two bounds

The corner sums 0 and $2n-2$ each identify a cell on their own. Neither can be present in a fragile board. Deleting one cell now leaves a clearing board using at most $4n-3$ possible clue labels. The three independent relations in the [rank argument](silence-longest.md) still hold on this smaller label set. They leave dimension $4n-6$, so the original board had at most $4n-5$ cells.

The proposed bound saves one more. The experiment checks examples of sizes $6,10,14,18,20,23$ on sides three through eight. Only the first three sizes come with exhaustive optimality checks.

## Further reading

[Dynamic Epistemic Logic](https://plato.stanford.edu/entries/dynamic-epistemic/) discusses public announcements and puzzles about what others know.

[Lean statements and supporting proofs](../Silence/Fragile.lean) · [Reproduce the experiments](../experiments/silence.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
