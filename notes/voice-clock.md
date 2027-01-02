# The last person to stop

**EE-404 · Random dynamical systems**

> **Start with one or two people at each integer opinion 0,…,n−1. Each round, everyone simultaneously takes the mean of all opinions within distance one of their own, counting people separately and including themselves. Choose each initial multiplicity independently by a fair coin. Let T be the number of rounds until the first stationary configuration. Is there a real c > 0 such that E[T] − c log n stays bounded as n grows, using natural logarithms?**

## A first source of randomness

At three sites, 111 and 222 both take two rounds. In 211 the person at site one first moves to $3/4$, while the other two sites move to $1/3$ and $3/2$. The endpoints are still too far apart to hear one another next round, and the process takes three rounds. Across the eight equiprobable patterns, five take two rounds and three take three.

## Local events on a long line

Inside a run of six sites with multiplicities 221221, look at the third and fourth sites. The third stays put and the fourth moves one fifth to the right. This opens a permanent gap in the very first round. Disjoint copies of this event use independent coins, so long stretches without such a barrier have exponentially small probability in their length.

The remaining issue is the distribution of the settling times of the separated pieces, including less conspicuous slow patterns. An upper bound on their lengths alone would not determine the constant or the size of the error.

## Further reading

[The Hegselmann–Krause dynamics for equally spaced agents](https://arxiv.org/abs/1406.0819) studies the single-occupancy starting configuration on the line.

[Lean statements and supporting proofs](../Voices/Time.lean) · [Reproduce the experiments](../experiments/voices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
