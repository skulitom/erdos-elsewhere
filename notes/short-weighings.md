# The total length of a weighing plan

**EE-110 · Extremal set systems**

> **On a circle of hm coins, exactly h−1 are heavy. Use (h−1)m fixed arc counts that determine the heavy set. For even h ≥ 4 and m ≥ 3 is the minimum sum of arc lengths 2(h−1)m + m−2?**

## The graph on the gaps

Index the $n=hm$ gaps around the circle. Join the two ends of each measured arc by an edge. Full turns tell us nothing and can be treated as loops.

A plan works precisely when **every nonempty proper union of connected components occupies at least $h$ cyclic runs**. To see this, subtract the two indicator words in a collision and take prefix sums, which return to zero. These sums agree across each edge. A nonconstant prefix word has a threshold separating it into two nonempty classes. There are at most $2(h-1)$ changes of class, violating the run condition.

Conversely take the indicator of a forbidden union. Its successive differences specify two disjoint sets of at most $h-1$ coins each, with matching readings. Pad both by the same unused positions to reach $h-1$. There is room since $n\ge 2(h-1)$.

## Why the budget is tight

There are at least $m$ components by the edge budget. Each needs at least $h$ vertices, so every component has exactly $h$, with no two adjacent. Repeating the word $0,1,\ldots,m-1$ exactly $h$ times and connecting like symbols attains this test count. Every useful arc now costs at least two.

For a fixed partition, the cheapest way to connect each class is to join consecutive occurrences around the circle, omitting its largest gap. Indeed any other edge can be replaced by a path through intervening occurrences of the same total length, then a spanning tree extracted.

For $h=m=4$ try the following gap classes.

$$ \{0,2,4,6\},\quad \{1,11,13,15\},\quad
   \{3,5,8,10\},\quad \{7,9,12,14\}. $$

The lengths sum to $6+6+7+7=26$. The script searches partitions rather than test lists. Lean states the question directly for cyclic measurements and proves the cost bound under a minimum length condition.

## Further reading

[Coin Weighing with Interval Queries](https://www.pacm.princeton.edu/events/coin-weighing-interval-queries) introduces the interval restriction on a row of coins.

[Lean statements and supporting proofs](../Scales/Wire.lean) · [Reproduce the experiments](../experiments/scales.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
