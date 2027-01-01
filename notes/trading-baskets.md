# Can we trade our way there?

**EE-162 · Fair reconfiguration**

> **Three people rank 3m gifts strictly. A fair division gives each m gifts and lets no rival lead a person by more than one in any prefix of that person's ranking. Can any two fair divisions be joined by at most 2m swaps of gifts, remaining fair throughout?**

## A path through the acceptable divisions

Number the gifts from zero. An allocation is a string of owners A, B and C in gift order, with $m$ occurrences of each letter. Each person ranks all $3m$ gifts, best first. For each initial segment of that person's ranking, count the three letters. The person accepts if neither rival ever leads **their own** count by more than one. A division is fair when all three accept.

A move interchanges the owners at two gift positions. With a shared ranking ABCABC can reach BCABCA by the following four moves, in ranking order.

$$
\mathrm{ABCABC}\to\mathrm{BACABC}\to\mathrm{BCAABC}\to
\mathrm{BCABAC}\to\mathrm{BCABCA}.
$$

Every block of three contains each owner once at every step. With a common order these are exactly the fair divisions, so working block by block needs at most $2m$ moves.

## Why the budget is sharp

Suppose every A gift must end up with B, every B gift with C and every C gift with A. Track the permutation of gift positions induced by the swaps. Every cycle has length divisible by three, so the final permutation has at most $m$ cycles. Starting with $3m$ cycles and losing at most one per swap gives the lower bound.

For unrelated rankings, a swap can create a violation deep inside a prefix. The experiment builds edges first between all equal-size divisions, then restricts the graph to those passing the three tests. It computes shortest paths from every allowed division.

## Further reading

[Reconfiguration in Fair Division Revisited](https://arxiv.org/abs/2609.15358) examines exchanges with intermediate fairness conditions for utility profiles. The test here uses every prefix of three rankings.

[Lean statements and supporting proofs](../Baskets/Swaps.lean) · [Reproduce the experiments](../experiments/baskets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
