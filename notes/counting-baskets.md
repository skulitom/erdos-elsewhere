# How many ways to share?

**EE-161 · Ordinal fair division**

> **Three people each rank 3m gifts strictly. Must there be at least 5^m ways to give each person m gifts so that in every prefix of each person's ranking, neither rival has more than one gift more than that person?**

## Three different views

Number the gifts from zero. An allocation is a string of owners A, B and C in gift order, with $m$ occurrences of each letter. Each person ranks all $3m$ gifts, best first. For each initial segment of that person's ranking, count the three letters. The person accepts if neither rival ever leads **their own** count by more than one. A division is fair when all three accept.

With a common ranking every block of three consecutive positions starting at ranks $1,4,7,\ldots$ must contain all three letters. This follows by induction. At each multiple of three the counts must be equal, since the smallest and largest differ by at most one. Conversely, any permutation in every block works. This gives exactly $6^m$ divisions.

## One change of perspective

Take the three rankings

- A orders the gifts $0,1,2,3,4,5$.
- B uses $0,2,3,1,4,5$.
- C uses $0,3,1,2,4,5$.

The word ABCABC passes for the common order but fails for B here. At rank three B sees A, C, A. Meanwhile AABCBC, rejected in the common order, now passes. Counting the losses and gains gives 30 divisions.

The experiment represents the accepted divisions for one person as a set of bits. Intersection counts all three acceptances at once. Renaming gifts fixes A's order without changing the count.

## Further reading

[On the Number of Almost Envy-Free Allocations](https://arxiv.org/abs/2006.00178) studies lower bounds for counting allocations under fairness relaxations. Here three strict rankings and a test at every cutoff replace numerical utilities.

[Lean statements and supporting proofs](../Baskets/Count.lean) · [Reproduce the experiments](../experiments/baskets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
