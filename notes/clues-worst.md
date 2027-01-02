# Can the teacher always hide a quarter?

**EE-581 · Machine teaching**

> **The learner knows the target is a permutation of 1,…,n avoiding one specified pattern. For 321 this forbids entries a,b,c in increasing positions with c < b < a, and for 231 it forbids c < a < b. A clue reveals the value at a chosen position. For either pattern and every n ≥ 1, is the largest over targets of the minimum number of clues identifying that target uniquely equal to ⌊3n/4⌋?**

## A teacher selects examples

The learner may use the values revealed, the positions and the promise of avoidance. There is no shared convention about which examples a teacher would prefer. If two permitted permutations fit the clues, the lesson is incomplete.

Take 2143 for 321 avoidance. Swapping **any** two positions preserves avoidance. Thus leaving even two positions hidden fails. The same argument works for 4123 under 231 avoidance.

## A lower bound for every length

Concatenate copies of the four-letter example, shifting values so that each new block uses the next available integers. A forbidden triple cannot cross a block boundary because its last value must be smaller than its first. Consequently each block still costs three.

For a final block of length three use 213 or 312 respectively, each costing two. A pair costs one and a singleton costs zero. This gives $\lfloor3n/4\rfloor$ altogether. The challenge is finding enough positions to hide for a permutation with no obvious block boundaries.

The program groups candidate permutations by their entries at specified positions. It also searches from the other direction at larger sizes, trying alternative assignments to just the hidden positions.

## Further reading

[On the Complexity of Teaching](https://www.sciencedirect.com/science/article/pii/S0022000085710033) studies the smallest set of examples that distinguishes a target from other members of a known class.

[Lean statements and supporting proofs](../Clues/Worst.lean) · [Reproduce the experiments](../experiments/clues.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
