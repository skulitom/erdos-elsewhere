# Add one more available height

**EE-534 · Geometric probability**

> **Sample k distinct integers from 1 through n in uniform random order, 3 ≤ k ≤ n, and place them at equally spaced sites. Do the first and last sites have at least as great a probability of seeing each other when the height range grows to 1 through n+1, with k fixed? Visibility requires every intermediate point to lie strictly below the endpoint segment.**

## Count from the low end

Suppose the first height is $a$ and the last is $b>a$. Work from left to right. At interior position $j$, the number of positive integer heights strictly below the line is

$$a+\left\lfloor\frac{(b-a)j-1}{k-1}\right\rfloor.$$

All $j$ previously assigned heights are below the new ceiling, and $b$ is above it. Subtract $j$ and truncate at zero. Multiplying these counts for $1\le j\le k-2$ counts every successful completion. Double the sum over $a<b$ by reflection, then divide by the falling factorial $n(n-1)\cdots(n-k+1)$.

## A plateau

For three sites the probability goes from $1/3$ to $5/12$ as the height range grows from three to four. For four sites the probabilities at four and five levels are both $1/4$. Six sites give a longer plateau, with $41/360$ at six, seven and eight levels.

Adding a possible height changes both the normalization and the strict inequalities. Is there a coupling that never turns a success into a failure? [EE-535](skyline-alternation.md) takes continuously distributed heights instead.

## Further reading

[Sequential visibility-graph motifs](https://arxiv.org/abs/1512.00297) examines local visibility patterns. Here the possible heights are sampled without replacement.

[Lean statements and supporting proofs](../Skyline/Levels.lean) · [Reproduce the experiments](../experiments/skyline.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
