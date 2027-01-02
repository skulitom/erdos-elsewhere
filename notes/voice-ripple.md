# One extra listener moves the boundaries

**EE-403 · Sensitivity of consensus**

> **Start with one or two people at each integer opinion 0,…,n−1. Each round, everyone simultaneously takes the mean of all opinions within distance one of their own, counting people separately and including themselves. Compare a single person everywhere with the same start plus one extra person at 3. Call an adjacent pair of sites changed if its original people finish together in exactly one of the two runs. If d(n) counts changed pairs, is d(n+6) = d(n)+2 for every n ≥ 5?**

## One vote, four changed boundaries

At seven sites both runs finish with three camps. Write bars between sites that no longer agree.

```text
012|3|456
01|234|56
```

The upper row is the single-occupancy run. Doubling the center produces the lower one. There are two boundaries in each and none coincide. All but the first and last adjacent pairs have changed status.

## A six-step recurrence

On a long line, groups detach from the ends and leave shorter lines to evolve. If the detachments of the two processes can be coupled after shifting their fronts, one might get an exact recurrence even though their positions differ. The predicted increment would imply $d(n)/n\to1/3$. The starting point matters since $d(4)=1$ and $d(10)=4$.

## Further reading

[The Hegselmann–Krause dynamics for equally spaced agents](https://arxiv.org/abs/1406.0819) studies the single-occupancy starting configuration on the line.

[Lean statements and supporting proofs](../Voices/Ripple.lean) · [Reproduce the experiments](../experiments/voices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
