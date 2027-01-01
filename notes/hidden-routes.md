# Different ways to succeed

**EE-132 · Reliability theory**

> **Two binary series and parallel networks each use n independent switches, each once, and have the same reliability for every common closing probability p. Must the larger number of inclusion-minimal sets of switches sufficient for success be at most (9/8)^n times the smaller?**

## Count minimal routes

A leaf has one route. A series node needs a minimal route on each side, giving a product of counts. At a parallel node a minimal route can only use one side, so the counts add.

Take two disjoint copies of a single switch in series with a parallel pair, and join the copies in parallel. There are four routes. Alternatively put a parallel pair in series with a group having three parallel branches of lengths one, one and two. There are six routes. The success probabilities agree because

$$ 1-\big(1-p(2p-p^2)\big)^2
   =(2p-p^2)\big(1-(1-p)^2(1-p^2)\big). $$

## Why a constant per switch?

Repeating the first circuit $k$ times in series and likewise repeating the second raises their common response to the $k$th power. The ratio becomes $(3/2)^k$ on $6k$ switches. Even one counterexample to the proposed bound would thus give arbitrarily large ones.

The experiment compares exact coefficient tuples. At each tuple it retains the least and greatest route counts. Lean proves the six-switch identity and the multiplication rule for the two quantities in a series repetition.

## Further reading

[The Synthesis and Analysis of Stochastic Switching Circuits](https://arxiv.org/abs/1209.0715) studies how to realize prescribed probabilities with independent switches.

[Lean statements and supporting proofs](../Gates/Routes.lean) · [Reproduce the experiments](../experiments/gates.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
