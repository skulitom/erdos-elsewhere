# How many shelf profiles?

**EE-133 · Enumerative combinatorics**

> **Repeat a reading list containing each of n books exactly twice, moving each book to the front after reading it. Let Hₙ count the different histograms of shelf positions over one full period in steady state. Does the nth root of Hₙ tend to 27/4?**

## A crude count and a restriction

Read a cyclic word of length $2n$ with each title appearing twice. The shelf is in order of most recent use. If $r$ distinct other books intervene between two requests for the same book, the second request finds it in position $r+1$, counting from one. Lean records this position at the **start** of the gap. This convention shifts which occurrence gets the number and preserves the histogram.

The vector of counts is a weak composition of $2n$ into $n$ slots. There are $\binom{3n-1}{n-1}$ candidates. Stirling’s formula gives exponential rate $27/4$.

A title's two readings sum to at least $n+1$, since every other title must occur in one or both gaps. Thus for $2i\le n$ the bottom $i$ ranks by number have no more observations than the largest $i$ ranks. There is a parity condition as well. Two distinct titles contribute four to the total number of intervening titles if they alternate, and two otherwise. The sum of all positions is therefore $n(n+1)+2c$ where $c$ counts alternating pairs.

## An example at four

The list `AABBCDDC` has histogram $(3,1,1,3)$. The two readings of C are two and three. Each other book contributes one and four.

The script gives a new book the next unused name on first appearance. It runs the shelf through one warm-up period and one measured period. Lean deduplicates the histogram vectors and asks for the lower exponential rate using rational test values. The upper rate follows from the composition count.

## Further reading

[Predicting Whole-Program Locality through Reuse Distance Analysis](https://www.cs.rochester.edu/~cding/Documents/Publications/pldi03.pdf) uses the number of distinct intervening items as a measure of locality.

[Lean statements and supporting proofs](../Shelves/Distances.lean) · [Reproduce the experiments](../experiments/shelves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
