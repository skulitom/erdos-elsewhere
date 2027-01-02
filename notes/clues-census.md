# Two counts of the hardest lessons

**EE-582 · Enumerative learning theory**

> **The learner knows the target is a permutation of 1,…,n avoiding one specified pattern. For 321 this forbids entries a,b,c in increasing positions with c < b < a, and for 231 it forbids c < a < b. For n = 4h, h ≥ 1, count targets requiring exactly 3h revealed positions to identify uniquely. Are the counts 4^(h−1) for 321 and binom(3h,h)/(2h+1) for 231?**

## A candidate structure for 321

The [clue cost](clues-worst.md) counts positions, and the census counts permutations. For 321 avoidance the small extremizers start and end with a descending pair. Between these, put $h-1$ consecutive four-letter blocks. Each block uses one of

$$2143,\quad2413,\quad3412,\quad3142$$

in relative order, and all values in each new block exceed every earlier value. This describes the lists found through length twelve. It suggests $4^{h-1}$ possibilities.

## A different count for 231

The three length-eight examples are 41238567, 84123567 and 81237456. The second and third start with the largest value and wrap a four-letter example on opposite sides of three increasing entries. Together with ordinary concatenation this suggests a three-way recursive decomposition.

The proposed second count is the number of ordered full ternary trees with $h$ internal nodes. At $h=5$ the formulas give 256 and 273. A proof would need to explain why the small building rules persist. No enumeration at length twenty is asserted.

## Further reading

[On the Complexity of Teaching](https://www.sciencedirect.com/science/article/pii/S0022000085710033) studies the smallest set of examples that distinguishes a target from other members of a known class.

[Fuss–Catalan Numbers](https://www.robertdickau.com/fusscatalan.html) illustrates the ternary tree interpretation of the second proposed sequence.

[Lean statements and supporting proofs](../Clues/Census.lean) · [Reproduce the experiments](../experiments/clues.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
