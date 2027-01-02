# Can an observer see the direction?

**EE-559 · Controlled Markov chains**

> **A binary ring has n ≥ 3 sites. At each step a controller who sees the past and current word chooses left or right. Then a fresh uniform site copies its neighbor in that direction. For any fixed start, does every deterministic controller give the same probability to each finite sequence of counts of disagreeing edges observed after successive steps?**

## What the observer misses

At `001011`, copy consistently from the left. Exactly one out of 36 two-step site lists gives first four disagreeing edges and four ones, then two disagreeing edges and three ones. Copy consistently from the right and no list gives those same two observations.

If the observer sees only disagreeing edges, the one-step law is easy. A drop happens precisely when an isolated bit is selected. It removes two borders in either direction. But a move that preserves the count can change which bits are isolated next.

## Look backward one symbol at a time

Given a target history, assign each starting word the largest and smallest possible numbers of successful site lists. An empty history has score one. For the next target count, discard updates that miss it and sum the continuation scores over all choices of site. Optimize over the two directions **after** forming those sums. Equality of the largest and smallest scores says every controller gives the same probability.

An operator approach is to compare the left and right update operators with the projections that keep just one border count. Is there a subspace containing all target-history functions on which the directions agree?

## Further reading

[Coalescing random walks and the voter model](https://www.stat.berkeley.edu/~aldous/RWG/Book_Ralph/Ch14.S3.html) provides background on the usual dynamics. Here the controller selects a direction before the random site is revealed.

[Lean statements and supporting proofs](../Copying/Walls.lean) · [Reproduce the experiments](../experiments/copying.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
