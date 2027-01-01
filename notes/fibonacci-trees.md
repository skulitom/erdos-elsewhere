# How many optimal shapes?

**EE-258 · Extremal coding theory**

> **In a full ordered binary tree put a given list of weights on the leaves from left to right. The cost is the sum of each weight times its depth, with the root at depth zero. For every n ≥ 2 and every list of n weights from {1,2}, is the number of minimum-cost shapes at most the nth Fibonacci number, with F(1) = F(2) = 1?**

## One split, many ties

Let $N(w)$ count optimal shapes. A single leaf has one shape. For each root split attaining the minimum cost, multiply the counts for the two substrings, then add over all such splits. Different split positions cannot describe the same tree. At $1112$ the last leaf can sit at depth one in two different optimal shapes. The balanced tree ties them, making three in all.

## Why Fibonacci?

Start with a perfect tree of $m=2^a$ leaves. Choose $j$ leaves to expand into pairs. The $\binom mj$ results have $n=m+j$ unit leaves at two consecutive depths and are optimal. In general the identity

$$\sum_{j=0}^{\lfloor n/2\rfloor}\binom{n-j}{j}=F(n+1)$$

puts the Fibonacci scale close at hand. This construction uses just the terms where $n-j$ is a power of two. The difficulty is to control the new ties created by allowing twos.

## Further reading

[Alphabetic Coding with Exponential Costs](https://arxiv.org/abs/cs/0605099) studies a related ordered coding problem with a different objective.

[Lean statements and supporting proofs](../Leaves/Ties.lean) · [Reproduce the experiments](../experiments/leaves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
