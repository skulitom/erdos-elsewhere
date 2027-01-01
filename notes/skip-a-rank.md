# Skip a rank

**EE-077 · Extremal probability**

> **Let n = 2m+1 with m ≥ 1. The n distinct ranks 0 to n−1 arrive in uniformly random order. You know n and see only relative ranks so far. At each arrival, accept it and stop or reject it forever. You must take the last if still waiting. A known set of m final ranks wins. Is the optimal win probability minimized by taking the targets 1, 3, …, 2m−1?**

## Why leave out both endpoints?

At the last arrival the reward vector consists of zeros and ones. At the penultimate arrival, conditional on seeing relative rank $j$ starting at zero, the reward has the form

$$ \frac{(n-1-j) s_j + (j+1) s_{j+1}}{n}, $$

where $s_j$ indicates a target. Two adjacent targets give a guaranteed win at that position. An endpoint target can give a probability at least $(n-1)/n$. The odd set avoids both effects.

Of the $m$-subsets of $0,\ldots,2m$ that avoid both endpoints, exactly one has no adjacent elements. Packing $m$ targets separated by $m-1$ mandatory gaps fills all $2m-1$ interior positions. This argument concerns the shape alone. Optimal play uses the entire reward vector at every stage.

## A small tournament

For seven arrivals the 35 possible triples give a minimum of $59/105$ at $\{1,3,5\}$. The top three give $117/140$. The [backward recurrence](target-blocks.md) computes both exactly. Lean verifies the two possible penultimate rewards for alternating targets, distinguished by the parity of $j$.

## Further reading

[Optimal selection of the k-th best candidate](https://arxiv.org/abs/1701.00052) studies a single prescribed rank. Here almost half the ranks pay, and we try to make the selection as hard as possible.

[Lean statements and supporting proofs](../Stopping/Band.lean) · [Reproduce the experiments](../experiments/stopping.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
