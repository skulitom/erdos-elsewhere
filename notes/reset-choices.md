# How many fastest words?

**EE-374 · Automata enumeration**

> **On states 0,…,n−1, A adds 1 modulo n. For 2 ≤ d < n, B sends 0 and d to 1 and fixes all other states. A reset word sends all starting states to one common state. For each n ≥ 15, is there some d giving at least 2^(n/3) distinct shortest reset words?**

## Two paths to the same destination

For $n=7,d=5$, the following shortest words both end at state 1 from every start.

```text
BAAAABAABAAAAB
BAABAAAABAAAAB
```

The first two blocks of As have exchanged lengths. This suggests looking for many local choices of order that preserve both progress and cost.

## Counting without enumerating the words

In the [backward subset search](reset-funnel.md), assign count one to each initial singleton. When a set first appears, inherit the count from the parent. For every other incoming edge at the same minimum depth add its parent's count too. The two labels count separately, even if their preimages coincide. Every successful word has exactly one final state, so starting at all singleton targets does not duplicate it.

At $n=18$ the search finds 541 shortest words at $d=13$, all of length 103. Maximizing the number of fastest words is a different objective from maximizing the time required.

## Further reading

[Černý Conjecture](https://mathworld.wolfram.com/CernyConjecture.html) introduces the problem of bounding the shortest reset word.

[Lean statements and supporting proofs](../Resetting/Choices.lean) · [Reproduce the experiments](../experiments/resetting.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
