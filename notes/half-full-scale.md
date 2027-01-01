# Half the coins are heavy

**EE-112 · Extremal combinatorics**

> **Choose q fixed interval counts on a row of 2q coins so that a single heavy coin would be located uniquely. If exactly q coins are heavy instead, must the plan give at least (3^q + 1)/2 distinct answer vectors?**

## The symmetric plan

Take the $q$ intervals $[i,i+q)$ for $0\le i<q$. Consecutive readings differ by the occupancy of coin $i+q$ minus that of coin $i$. Append the count on the complementary half to recover the last such difference too.

These $q$ signs also determine all answers. Their sum and the known total recover the first reading. A sign vector occurs if and only if it has an **even number of zeroes**. Each nonzero entry uses one coin, so exactly half the zero pairs must be filled twice. Counting these sign vectors gives

$$ \frac{(2+1)^q+(2-1)^q}{2}. $$

With $q=4$, the six ways to occupy two entire opposite pairs give a single report, four copies of the number two.

## A small search space

Number the gaps cyclically, identifying the two ends. Two adjacent coins with equal membership words would defeat the single-coin test. Thus every gap needs an endpoint, and $2q$ endpoints just suffice. Pair the gaps, using the nonwrapping arc for each edge. Complementing a query preserves all equalities at fixed weight. A chord joining consecutive gaps isolates a single coin and is allowed in principle.

One more observation removes these short chords for $q>1$. If both endpoints of a query are consecutive, the two coins immediately outside the isolated coin have the same membership in every test. Reject these matchings, then explicitly check all remaining single-coin words.

| $q$ | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- |
| Minimum | 5 | 14 | 41 | 122 | 365 |
| Maximum | 5 | 16 | 48 | 162 | 544 |

Lean counts the image of the fixed-size subsets. It also checks a collision in the symmetric plan and the loss of a coin when no test changes at a boundary.

## Further reading

[Coin Weighing with Interval Queries](https://www.pacm.princeton.edu/events/coin-weighing-interval-queries) introduces the interval restriction on a row of coins.

[Lean statements and supporting proofs](../Scales/Distinct.lean) · [Reproduce the experiments](../experiments/scales.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
