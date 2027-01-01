# How many neighbors can trade places?

**EE-061 · Linear extensions**

> **Let a partial order on n ≥ 1 items leave I unordered pairs incomparable. In a uniformly chosen linear extension let J count consecutive pairs that can be swapped without breaking the order. Is n times the expectation of J at least 2I, with equality exactly for disjoint unions of chains?**

## The benchmark

Suppose the order is a disjoint union of chains of lengths $a_1,\ldots,a_r$. Write a ranking as a word of chain names. Once the word is chosen, the order of all items is fixed. Thus each such word of the prescribed multiplicities is equally likely.

For $n\ge2$ the chance of different names at two specified consecutive positions is

$$ \frac{\sum_{i\ne j}a_i a_j}{n(n-1)}=\frac{2I}{n(n-1)}. $$

Summing over $n-1$ boundaries gives equality. The one-element order also gives equality.

## A strict example

If 0 precedes 1 and 2, with no comparison between 1 and 2, both rankings allow one swap. Thus $n\mathbb E J=3$ and $2I=2$. Adding the isolated element to a two-element chain instead gives three rankings and four swaps counted over those rankings. Then $n\mathbb E J=4=2I$.

## How to count without listing rankings

At each point in constructing a ranking, two consecutive choices can trade places exactly when both were available before either was taken. Weight each such ordered choice by the number of ways to reach the current state and the number of completions after the two choices.

Lean uses comparability with equality included. Its transitivity is equivalent to saying that the order splits into unrelated chains. The proofs check the two small examples, while the script checks both assertions over all compatible labelings through seven elements.

## Further reading

[An improved approximation ratio for the jump number problem on interval orders](https://www.sciencedirect.com/science/article/pii/S0304397513007639) studies minimizing the number of adjacent incomparable pairs over extensions. Here the statistic is averaged over every extension.

[Lean statements and supporting proofs](../Orders/Jumps.lean) · [Reproduce the experiments](../experiments/orders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
