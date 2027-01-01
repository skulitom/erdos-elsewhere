# One edit, two trades

**EE-197 · Fair division and adjacent swaps**

> **Three people strictly rank 3m gifts. Each has m gifts and in every prefix of each person's ranking neither rival leads that person by more than one gift. If one person exchanges two adjacent ranks, can fairness always be restored with at most two swaps of gift owners?**

## Combine two earlier experiments

[EE-161](counting-baskets.md) tested fairness at every prefix. [EE-181](waiting-to-swap.md) studied neighboring swaps in a row of cards. This time the neighboring swap occurs in **one ranking**, and a repair may exchange the owners of any two gifts.

Number the gifts from zero. An allocation is a string of owners A, B and C in gift order, with $m$ occurrences of each letter. Each person ranks all $3m$ gifts, best first. For each initial segment of that person's ranking, count the three letters. The person accepts if neither rival ever leads **their own** count by more than one. A division is fair when all three accept.

## Why the second exchange matters

Begin with gifts 0 through 8 assigned AAABBBCCC. The rankings, written best first, are

| Person | Before | After |
| --- | --- | --- |
| A | 472805163 | 478205163 |
| B | 486135072 | unchanged |
| C | 745831206 | unchanged |

After A exchanges ranks three and four, the top three gifts have owners BCC. C now leads A by two. The program tests every single exchange and none works.

Swap the owners of gifts 0 and 3, then those of gifts 1 and 8. The final assignment is BCAABBCCA. Intermediate states may violate the test. Since the three people play symmetric roles, the formal statement assigns the edit to person A.

## Further reading

[The Fragility of EF1 Allocations](https://arxiv.org/abs/2612.18859) studies the reallocation costs of changes to values. Here a single edit changes a strict ranking.

[Lean statements and supporting proofs](../Homecoming/Repair.lean) · [Reproduce the experiments](../experiments/homecoming.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
