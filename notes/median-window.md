# When to take the median

**EE-079 · Sequential decisions**

> **Let n be odd. The n distinct ranks 0 to n−1 arrive in uniformly random order. You know n and see only relative ranks so far. At each arrival, accept it and stop or reject it forever. You must take the last if still waiting. Only the final median wins. For each time t before the last, count the relative ranks at which stopping is strictly better than continuing optimally. Split the counts by parity of t. Is each subsequence weakly increasing up to a peak and then weakly decreasing?**

## The width of the decision

Imagine being allowed to reconsider at every time even if a particular play would already have stopped. At time $t<n$ form the set of relative ranks for which the conditional chance of winning immediately exceeds the optimal value from time $t+1$ onward. The cardinality of that set is the width. The [recurrence](target-blocks.md) specifies both values.

For 31 arrivals the positive widths, read **backward** from time 30, are

$$ 2,3,4,3,2,3,2,3,2,1,2,1. $$

The remaining earlier widths are zero. Splitting the displayed list into alternate terms gives

$$ (2,4,2,2,2,2),\qquad (3,3,3,3,1,1). $$

A flat top is allowed. In particular, three times of one parity should never show a middle value strictly less than both outer values. This is how the condition is written in Lean and it includes empty and constant sequences.

## Where parity enters

Given a current relative rank $j$ starting from zero, reversal sends it to $t-1-j$ and fixes the desired final median. Equal rewards therefore come in pairs, except possibly for the central rank at odd times. Even times must have even widths. That symmetry by itself permits arbitrarily many peaks.

## Further reading

[Optimal selection of the k-th best candidate](https://arxiv.org/abs/1701.00052) treats exact-rank selection. Here we track the changing width of a strict stopping region for the median.

[Lean statements and supporting proofs](../Stopping/Timing.lean) · [Reproduce the experiments](../experiments/stopping.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
