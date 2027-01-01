# Gifts on a tape

**EE-163 · Contiguous allocation**

> **Three people each rank 3m gifts laid out on a line. Can we give each person m gifts with at most 2m changes of owner along the line, while in every prefix of each person's strict ranking neither rival has more than one gift more than that person?**

## The order on the table

Number the gifts from zero. An allocation is a string of owners A, B and C in gift order, with $m$ occurrences of each letter. Each person ranks all $3m$ gifts, best first. For each initial segment of that person's ranking, count the three letters. The person accepts if neither rival ever leads **their own** count by more than one. A division is fair when all three accept.

Make a cut between two neighbors whenever their owners differ. There is no charge at either end. For the common ranking from left to right, ABC CBA ABC uses six cuts. Within each triple both gaps must be cut, and at the joins one can always reuse the preceding letter.

Even if the common ranking is scrambled relative to the line, the same budget suffices. Group gifts by consecutive threes in the ranking. Walk along the line, assigning different letters within each group. On seeing a group for the first time, copy the last owner if there is one. Each of the $m-1$ first encounters after the start saves a cut, leaving at most $(3m-1)-(m-1)=2m$.

## When the rankings differ

With A, B and C respectively reading 012345, 023145 and 031245, try AABCCB on the line in gift number order. It uses three cuts. The three people read AABCCB, ABCACB and ACABCB respectively. Each passes their own test.

The finite search keeps one ranking fixed by renaming gifts. It then varies the physical order too, because that renaming may have scrambled the line.

## Further reading

[Fair Division with Soft Conflicts](https://arxiv.org/abs/2602.20929) combines fairness with a cost on pairs of items. Here the cost penalizes separating neighbors.

[Lean statements and supporting proofs](../Baskets/Ribbon.lean) · [Reproduce the experiments](../experiments/baskets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
