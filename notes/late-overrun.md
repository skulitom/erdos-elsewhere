# How costly is the largest spread first?

**EE-323 · Reflected random walks**

> **Start at workload W = 0. Using a positive integer a updates W to W+a or max(0,W−a) by a fresh fair coin. Use a finite nonempty multiset of numbers at most M in a fixed order. Is the expected square of the final workload for the nonincreasing order at most M² above the minimum over permutations?**

## A small loss

Imagine equally spaced appointments, each with mean duration equal to the slot length. An appointment of type $a$ can run $a$ units long or short, with independent fair signs. Choose slots at least as long as the largest $a$. A short service can clear the backlog but cannot start the next appointment early.

The orders $5,3,3,2,2$ and $5,3,2,3,2$ have identical mean final workload $139/32$. Their final second moments differ by $2/32$ in favor of the second order. Thus a rule that looks sensible for high delays can still leave a little room for improvement.

## Where can the improvement come from?

For an incoming workload $w$ and type $a$, the conditional second moment after the update is

$$w^2+a^2-\tfrac12(a-w)_+^2.$$

Summing over the schedule, the contribution $\sum a_i^2$ is fixed. Only the expected squared unused capacity can change. The question is whether the best rearrangement can improve this correction by more than the entire square of the largest type.

The experiment groups ordered lists by their sorted multisets and compares the costs with exact integers. This also checks the bound for all lists of length at most seven with entries in $1,\ldots,5$.

## Further reading

[Performance of the smallest-variance-first rule in appointment sequencing](https://arxiv.org/abs/1812.01467) compares rules for ordering appointments when service times are uncertain.

[Lean statements and supporting proofs](../Waiting/Overrun.lean) · [Reproduce the experiments](../experiments/waiting.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
