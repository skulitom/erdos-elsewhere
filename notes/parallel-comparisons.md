# Comparisons in parallel

**EE-060 · Balanced pairs**

> **In a finite partially ordered set of width w, pick a linear extension uniformly at random. Can one choose ⌊w/2⌋ disjoint pairs of elements so that in each pair the probability of either order is at least 1/4? Width means the largest number of pairwise incomparable elements.**

## Why disjointness matters

If the order has no constraints, every pair is perfectly balanced and the only limit is the number of endpoints. For an example with constraints, take $0<2$ and leave 1 incomparable with both. The three extensions are `012`, `021` and `102`. There are two informative comparisons and both use 1.

In a disjoint union of chains of the same length, pair the chains and compare their first elements. Exchanging two equal chains reverses the outcome of a comparison and preserves the set of rankings. This proves the target for that family.

## What the quantifiers mean

The pairs are chosen before seeing the ranking. Only the individual probabilities are constrained. There is no independence requirement. Equivalently, draw an edge for every pair whose two orientation counts are both at least one quarter of the extension count. Ask for a matching of size $\lfloor w/2\rfloor$.

## Verification

A finite poset can be labeled in a compatible order. To add a new largest label, choose any downward closed set of old elements as its predecessors. The script enumerates all such labeled relations through seven elements. The maximum number of currently available first elements over all remaining sets is the width. Indeed the available elements are incomparable, and an antichain becomes available together after all its strict predecessors have been removed.

Lean asks for a matching for each given antichain size, which is equivalent to using the maximum size. It checks the three-element example and an arithmetic implication of the balancing threshold.

## Further reading

[On the 1/3–2/3 Conjecture](https://arxiv.org/abs/1706.04985) discusses balancing one comparison. The question trades probability for the number of disjoint pairs.

[Lean statements and supporting proofs](../Orders/Pairs.lean) · [Reproduce the experiments](../experiments/orders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
