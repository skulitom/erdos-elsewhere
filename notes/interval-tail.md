# Who needs a fifth step?

**EE-552 · Tail probabilities**

> **For a uniform single-cycle permutation p of 0,…,n−1 let f be its linear interpolation. Let q(n) be the probability that some integer unit interval has yet to fill [0,n−1] after four applications of f, including cycles where it never fills. Does n q(n) / log n tend to 16 as n tends to infinity, with natural logarithms?**

## A gap can inherit a delay

There are roughly two occurrences of adjacent values differing by one in a random permutation. Each such pair sends a unit interval to another unit interval. If that second interval is among the three-step failures from [EE-550](interval-mean.md), the original interval misses at time four.

Treating those images as uniform, independent probes of about $8\log n$ failures gives $16\log(n)/n$. Making this argument precise requires controlling dependencies, larger first images, and the difference between an expected count and a probability of at least one failure.

## Include the cycles that get stuck

At size four the map $(2,3,1,0)$ swaps the gaps at the two ends. At size five the map $(2,4,3,1,0)$ has two gaps still short at step four but finishes by step six. Both count toward the probability.

The scaled estimate is about 7.47 at size 192 and 10.00 at size 12,288. Only 23 of 3,000 trials at the latter size contribute to that estimate. The proposed value 16 comes from the mechanism above, with considerable room for the heuristic to fail.

## Further reading

[Combinatorial dynamics](https://www.scholarpedia.org/article/Combinatorial_dynamics) gives background on the patterns of periodic orbits.

[Lean statements and supporting proofs](../Intervals/Tail.lean) · [Reproduce the experiments](../experiments/intervals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
