# Can observation beat the quietest first?

**EE-321 · Stochastic scheduling**

> **Start at workload W = 0. Using a positive integer a updates W to W+a or max(0,W−a) by a fresh fair coin. Use each member of a finite multiset exactly once. Among all policies that may choose the next unused member after seeing the earlier outcomes, does the fixed nondecreasing order always minimize the expected sum of workloads immediately after the updates?**

## Small variation first

Imagine equally spaced appointments, each with mean duration equal to the slot length. An appointment of type $a$ can run $a$ units long or short, with independent fair signs. Choose slots at least as long as the largest $a$. A short service can clear the backlog but cannot start the next appointment early.

With types $1,2,3,4$, sum the cumulative workloads over all sixteen histories. Increasing order costs 114, exchanging the first two costs 121, and decreasing order costs 178. The question gives the challenger much more freedom than any one fixed permutation.

## Optimize a tree without listing the trees

For remaining multiset $A$ and workload $w$ define $V(A,w)$ as the minimum expected future sum. For each possible next type $a$, put $u=w+a$ and $d=\max(0,w-a)$. Average $u+V(A\setminus\{a\},u)$ and $d+V(A\setminus\{a\},d)$ and take the minimum. Cache by multiset and workload. The experiment multiplies each value by $2^{|A|}$ to keep integers throughout.

A policy in Lean is a binary tree whose children are plans for the two outcomes. A fixed schedule uses the same continuation on both branches. [EE-322](closing-delay.md) changes what we charge for.

## Further reading

[Performance of the smallest-variance-first rule in appointment sequencing](https://arxiv.org/abs/1812.01467) compares rules for ordering appointments when service times are uncertain.

[Lean statements and supporting proofs](../Waiting/Schedule.lean) · [Reproduce the experiments](../experiments/waiting.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
