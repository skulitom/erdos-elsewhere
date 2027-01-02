# A star left after pruning

**EE-567 · Random graph algorithms**

> **Shuffle the edges of the complete bipartite graph with four left vertices and n ≥ 3 right vertices. Keep edges in order unless they close a cycle. Condition on every right degree being at most two. Delete the right leaves and replace each right degree-two vertex by an edge between its neighbors. Is the probability of a star on the four left vertices strictly decreasing in n with limit 4/15?**

## A benchmark with six edges

Run the greedy algorithm directly on four vertices with all six edges. For one specified star its three edges can be accepted in six orders. The successive numbers of eligible edges are $6,5,3$. Summing over four possible centers gives $4\cdot6/(6\cdot5\cdot3)=4/15$.

In the bipartite problem a successful connector is a right vertex used twice. For large $n$ the earliest potential links between different pairs of left vertices may behave nearly like independent proposals. For small $n$ the proposals compete for right vertices.

## Keep track of what can still be used

For each component with left vertices, record each left vertex's current degree after contraction and the number of its right leaves. A fresh right vertex adds a leaf. A leaf can be used to join a different component, becoming a connector. An edge using an existing connector to join a different component violates the conditioning and is counted as a failure.

Weight each update by its number of eligible edges. Retain failures in the denominator until the final division by the probability of satisfying the condition. At sizes 3, 4, 8 and 17 the resulting star probabilities are about $0.28992,0.28549,0.27831,0.27387$.

## Further reading

[Models of random spanning trees](https://arxiv.org/abs/2407.20226) studies random greedy tree probabilities including stars in complete graphs.

[Lean statements and supporting proofs](../Kruskal/Star.lean) · [Reproduce the experiments](../experiments/kruskal.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
