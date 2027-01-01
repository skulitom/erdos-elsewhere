# A single product wins at every threshold

**EE-390 · Extremal representation theory**

> **In the Schur product s(n−a,a) s(n−b,b), with 0 ≤ a ≤ b ≤ n/2, count the distinct shapes having coefficient greater than d. For all integers 0 ≤ 3d ≤ n, is the maximum attained at a = b = ⌊n/3⌋ and equal to (k+1)(2k²+3k+2)/2 + r(k+1)², where n−3d = 3k+r and 0 ≤ r < 3?**

## Four tests at once

At $n=9$ the product $s_{(6,3)}^2$ has 34 shapes occurring once, 17 twice, six three times and one four times. Read the histogram from right to left and keep a running total.

| Threshold $d$ | 0 | 1 | 2 | 3 |
| --- | ---: | ---: | ---: | ---: |
| Coefficient $>d$ | 58 | 24 | 7 | 1 |

The first number counts distinct outputs. Adding all four numbers gives 90, the total multiplicity. Weighting by successive odd numbers gives 172, the sum of squares of the coefficients. The question proposes simultaneous maximization of all these statistics.

## A route through the first layer

Suppose the [staircase rule](strip-staircase.md) holds. At threshold $d$, all products that still have a summand can be reduced to size $n-3d$. The proposed best pair reduces to the proposed best pair at that size. The difficulty would then lie entirely in counting the shapes that appear at least once.

The paired factors need not be unique. At $n=5$, the squares of $s_{(4,1)}$ and $s_{(3,2)}$ both give 15 shapes, three of them repeated.

## Further reading

[On sums of tensor and fusion multiplicities](https://arxiv.org/abs/1103.2943) studies the total number of summands counted with multiplicity.

[Lean statements and supporting proofs](../Strips/Layers.lean) · [Reproduce the experiments](../experiments/strips.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
