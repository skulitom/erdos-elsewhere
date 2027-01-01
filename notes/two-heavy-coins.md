# Two heavy coins in a row

**EE-109 · Adaptive search**

> **Exactly two of n coins in a row are heavy. A test counts the heavy coins in any consecutive interval, chosen after seeing previous answers. For n = 4^d can one always identify the pair in at most 3d + C tests for some absolute C?**

## Why nine coins need a fifth test

A test on $r$ out of $n$ consecutive positions leaves branches of sizes

$$ \binom{n-r}2,\qquad r(n-r),\qquad \binom r2. $$

With nine coins and four tests the first answer can leave at most $3^3=27$ possibilities, so that count alone does not decide the case. After a near-halving the hardest branch is a rectangle, one coin on each side. An interval that touches both sides can take only a suffix from the left and a prefix from the right. A cut in the middle can also leave the zero-answer branch split across two ends. Both effects are included in the exact search.

| Coins | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Worst-case optimum | 2 | 3 | 4 | 4 | 5 | 5 | 5 | 6 | 6 | 6 |

## An intermediate rate

Two binary searches cost $4d$ tests. Bisect on whether a prefix contains at least one coin, then on whether it contains both. Counting leaves gives the necessary condition $3^t\ge \binom{4^d}2$, with leading coefficient about $2.52$ in $d$.

One possible approach to the gap is to build a reusable search on blocks. Once a test separates the coins into two ordered intervals, a six-test strategy for two groups of nine can be repeated at finer scales by replacing each position with a subblock. The constant in the question asks for a more efficient strategy.

Lean uses a predicate on the surviving pairs at every node. Branches with no survivors count as solved and trees can be padded by a repeated test on a nonempty row.

## Further reading

[Coin Weighing with Interval Queries](https://www.pacm.princeton.edu/events/coin-weighing-interval-queries) introduces the interval restriction on a row of coins.

[Certified exact bounds for adaptive quantitative group testing with two defectives](https://arxiv.org/abs/2609.38489) studies the two-defective problem with arbitrary test subsets. Our tests must be intervals.

[A Simple and Efficient Strategy for the Coin Weighing Problem with a Spring Scale](https://arxiv.org/abs/1805.02977) studies adaptive spring-scale strategies for a known total weight.

[Lean statements and supporting proofs](../Scales/Adaptive.lean) · [Reproduce the experiments](../experiments/scales.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
