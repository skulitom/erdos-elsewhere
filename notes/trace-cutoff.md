# A threshold at 815

**EE-531 · Asymptotic enumeration**

> **Let B(n,k) count loopless directed multigraphs on n labeled vertices with k indistinguishable edges and equal indegree and outdegree at each vertex. Write Dₖ for the number of derangements of k objects. For each odd k ≥ 7, does B(n,k)² < B(n,k−1)B(n,k+1) hold for integers n ≥ k exactly from some Nₖ > k onward, with (((k+1)Dₖ/(2k+4))−Nₖ)/k² tending to 1/4 along odd k?**

## A count that stops depending on the margin

An edge $i\to j$ is an entry off the main diagonal. When the outdegree of each vertex is at most $r$, add the diagonal entries needed to make every row sum $r$. The column sums are then also $r$. In a balanced loopless multigraph the edges entering a vertex are distinct from those leaving it. Its outdegree is at most $k/2$, so the margin $r=k$ used in Lean certainly suffices.

## Why derangements?

For fixed $k$, choose the nonisolated vertices first. There are at most $k$ of them. If all $k$ occur, each has one outgoing and one incoming edge, so the graph is a derangement. This contributes $D_k\binom nk$.

With $k-1$ vertices, one has degree two in each direction and all others have degree one. Split that vertex into two copies. A derangement of the $k$ copies must avoid both arrows between the two special copies. Inclusion-exclusion gives $D_k-2D_k/(k-1)+D_{k-2}$ possibilities. Each collapsed graph occurs four times from the two orders of the incoming and outgoing edges. These two highest degrees in $n$ suggest the estimate in the question.

| $k$ | Estimate | First dip $N_k$ |
|---:|---:|---:|
| 7 | 824 | 815 |
| 9 | 60680 | 60664 |
| 11 | 6777493.846… | 6777469 |
| 13 | 1069036701.6 | 1069036666 |

## Checking huge thresholds exactly

First allow loops and group equal row and column margins by their sorted partition. Removing the loop choices multiplies the ordinary edge-count series by $(1-z)^n$. For fixed $k$ this yields a polynomial $B(n,k)$ of degree at most $k$.

The difference $B(n,k-1)B(n,k+1)-B(n,k)^2$ therefore has degree at most $2k$. Interpolate it in $n-k$ at $2k+1$ points. In the checked range its nonzero coefficients change sign just once, from negative to positive in ascending powers. Descartes' rule and evaluations at consecutive integers certify the threshold. The asymptotic correction remains a separate prediction.

## Further reading

[A Markov Basis for Conditional Test of Common Diagonal Effect in Quasi-Independence Model for Square Contingency Tables](https://arxiv.org/abs/0802.2603) gives a statistical setting for the fixed-diagonal counts. This question concerns their stable values.

[Lean statements and supporting proofs](../Tablesums/Cutoff.lean) · [Reproduce the experiments](../experiments/tablesums.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
