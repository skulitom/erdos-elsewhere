# How many blanks can one clue settle?

**EE-584 · Extremal permutation patterns**

> **Let n = 2k−1 with k ≥ 3. A teacher holds a permutation of 1,…,n with no entries a,b,c in increasing positions satisfying c < a < b. A set of revealed positions leaves multiple such completions, but adding any one hidden position with its true value identifies the target. Is it impossible to leave more than k positions hidden, with exactly 2^(k−1) pairs of target and revealed set leaving k hidden?**

## Count the lesson together with its target

At length five the target 14235 works with either of two choices of positions. Show positions two and three, giving the rival 54213. Show positions two and four instead, giving the rival 54132. Reversing the roles of target and rival in each of these lessons makes four pairs in all.

At length three, leaving two blanks gives twelve pairs. This is why the proposed formula begins at length five.

## The largest entry splits the problem

All entries to the left of the largest must be smaller than all entries to its right. Otherwise the two out-of-order entries and the maximum would realize the forbidden triple. Conversely a split with this property and avoiding halves works. This gives the experiment a way to generate every candidate once.

If the largest position is visible, the two residual problems are independent. Ambiguity in one half cannot survive alongside a blank in the other, since filling that blank would leave the ambiguity intact. Controlling competing locations for a hidden maximum is the harder case.

## Further reading

[On the Complexity of Teaching](https://www.sciencedirect.com/science/article/pii/S0022000085710033) studies the smallest set of examples that distinguishes a target from other members of a known class.

[Lean statements and supporting proofs](../Clues/Hidden.lean) · [Reproduce the experiments](../experiments/clues.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
