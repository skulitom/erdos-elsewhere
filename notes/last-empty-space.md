# The last empty space

**EE-200 · Limited independence and circular parking**

> **On a circle with m ≥ 2 parking spaces, m−1 drivers each choose a starting space uniformly. Every pair of choices is independent. In label order each driver parks at the first free space clockwise, starting with the chosen one. Is the expected total number of steps driven at most C m^(3/2) for an absolute C?**

## Back where we started

[EE-001](empty-arc.md) asked how large a gap pairwise independent points can hide. [EE-100](one-empty-arc.md) required exactly one empty arc. [EE-101](parking-tail.md) gave drivers a queue. Here there is always one empty space **after parking**, even when several spaces went unrequested.

Number the spaces $0,\ldots,m-1$ clockwise. A driver who gets the requested space pays zero. Passing an occupied space costs one. Let $D$ be the sum of these costs. The Lean target squares the estimate, absorbing the square of the constant into a new constant.

## Cut at the last vacancy

No driver ever passes the final vacant space. Cut the circle just after it. If $h_i$ drivers request space $i$ and $Q_i$ cross the edge following $i$, then

$$Q_i=\max(0,Q_{i-1}+h_i-1),\qquad D=\sum_i Q_i.$$

Starting from zero at the vacancy determines the counts. Equivalently $Q_i$ is the greatest excess of requests over spaces in any arc ending at $i$, including the empty arc. This expression is independent of arrival order. It also shows why averaging over rotations and over driver labels preserves the objective.

## Five spaces, exactly

Only two patterns are needed. The digits in each row are **counts** of requests at spaces $0,1,2,3,4$ in order. Choose a row with the given probability, rotate it uniformly and distribute its requests uniformly among the four labeled drivers.

| Counts | Probability | Steps | Same-site pairs | One step apart |
| --- | ---: | ---: | ---: | ---: |
| 21100 | 4/5 | 3 | 2 | 3 |
| 20200 | 1/5 | 2 | 4 | 0 |

In the first row the extra driver from space zero creates a queue that travels three steps before it clears. In the second row two separate queues each travel one step.

Pairs are ordered, with distinct drivers. Let $A_j$ count pairs whose starting spaces differ by $j$ clockwise. Uniformity and pairwise independence require $\mathbb E A_j=(m-1)(m-2)/m$. After the two randomizations this condition is also sufficient. Each ordered pair of drivers then has probability $1/m$ of each offset, and rotation makes its first location uniform given the offset.

Here the means for $A_0,A_1$ are both $12/5$. Since $A_1=A_4$, $A_2=A_3$ and the five counts sum to twelve, every offset has the required mean. The expected cost is $(4\cdot 3+2)/5=14/5$.

For the other direction, the deterministic inequality

$$D+2\le A_0+A_1$$

holds on all $5^4$ starting lists. To see what it buys, award each unordered pair two points for a tie, one for neighboring spaces and zero otherwise. Its expected score is $2/5+2/5=4/5$. The six pairs score $A_0+A_1$ in total, so $\mathbb E D\le 6\cdot 4/5-2=14/5$. This argument applies to every legal law, even one that distinguishes the labels.

## A fifty-outcome proof in Lean

Here is a smaller way to sample an optimizer. Now each digit gives one **driver’s choice**, in label order. Pick one of the ten strings uniformly and add one common uniform residue modulo five to all four digits.

```text
0012   0021   0102   0144   0201
0220   0330   0343   0414   0433
```

For any two columns, each of the five differences occurs twice. The common rotation therefore gives each ordered pair of starting spaces probability $2/50=1/25$. Eight strings have counts of type 21100 up to rotation, and two have type 20200. Theorem [`exactFive`](../Homecoming/Vacancy.lean) proves both attainment and optimality under the same `legal` predicate used in the main question. It includes the checks of the 625 starting lists and the averaging argument.

## The gap in the general bound

The count on a fixed arc of length $s$ has variance at most $s$ by pairwise independence. Pad the line of $m$ sites to a power of two with dummy sites receiving no requests. At each dyadic scale, the expected largest absolute deviation from the mean among aligned blocks is at most $\sqrt m$. Indeed its square is bounded by the sum of the squared deviations, whose expectations sum to at most $m$.

Each circular arc splits into at most two ordinary intervals. Each interval is a union of at most two aligned blocks of each size in a maximal dyadic decomposition. An excess over the number of spaces is no larger than the deviation above the mean. Thus $\mathbb E D\le4m^{3/2}(1+\lceil\log_2 m\rceil)$.

Even fully independent requests give the $m^{3/2}$ scale from below. For even $m$, consider the half-circle ending at each edge. The positive part of its excess has expectation of order $\sqrt m$ by the binomial central limit theorem. Summing this lower bound on $Q_i$ over the $m$ edges gives the claimed order from below.

## Reproduce the finite optima

The experiment gives a probability mixture and a matching upper bound for each size from 3 through 11. For each upper bound it checks an affine inequality in the $A_j$ on **every** request-count vector up to rotation. A linear program suggested the coefficients. The published checker uses only integer and rational arithmetic.

| Spaces | Maximum expected steps | Patterns up to rotation |
| ---: | ---: | ---: |
| 3 | 1/3 | 2 |
| 4 | 5/4 | 5 |
| 5 | 14/5 | 14 |
| 6 | 247/54 | 42 |
| 7 | 93/14 | 132 |
| 8 | 83/9 | 429 |
| 9 | 7031/567 | 1,430 |
| 10 | 2007/130 | 4,862 |
| 11 | 14863/792 | 16,796 |

## Further reading

[Parking functions, from combinatorics to probability](https://arxiv.org/abs/2103.17180) studies random parking models and displacement.

[Probabilizing Parking Functions](https://arxiv.org/abs/1611.09821) gives background on parking statistics.

[Lean statements and supporting proofs](../Homecoming/Vacancy.lean) · [Reproduce the experiments](../experiments/homecoming.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
