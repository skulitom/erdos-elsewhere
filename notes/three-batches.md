# Close the lab twice

**EE-111 · Search in rounds**

> **Two heavy coins hide among n in a row. Each of three rounds permits up to t interval counts, all chosen before any answers from that round are seen. Is the largest searchable n equal to (3/2)t³ + O(t²)?**

## A plan for even budgets

Let $t=2m$. Split the row into $3m$ blocks, each containing $t^2$ coins. In round one measure the intervals between block boundaries $i$ and $i+m$, for $0\le i<2m$.

These counts tell us **how many coins are in every block**, including the case where both heavy coins are in the same block. Indeed, a collision would make the difference of prefix counts periodic of period $m$ on the block boundaries. A nonconstant periodic difference changes at least six times around the circle. Moving two coins changes at most four block entries.

If the coins are together, split that block into $t$ pieces of size $t$. The $t$ separate counts reveal the occupied pieces. In the final round check all positions if both are together.

Whenever two occupied regions are known with one coin in each, spend $m$ counts on each. To distinguish $2m$ ordered pieces in a single region, weigh the $m$ half-length intervals starting at offsets $0$ through $m-1$. The membership words are distinct. This completes the plan for $(3/2)t^3$ coins. Rounding an odd budget down loses only a quadratic term.

## What an upper bound needs to track

Up to $2t$ endpoints cut a row into at most $2t+1$ regions. Always keeping both coins inside a largest region gives
$n\le 2(2t+1)^3$. An improvement needs to charge for two coins in different regions as well. If several different pairs of regions give the same first answers, the *same* next batch must serve all those pairs.

The experiment groups surviving pairs by their full vectors of answers, discarding duplicate partitions. Lean expresses the upper and lower estimates with a common constant.

## Further reading

[Coin Weighing with Interval Queries](https://www.pacm.princeton.edu/events/coin-weighing-interval-queries) introduces the interval restriction on a row of coins.

[Lean statements and supporting proofs](../Scales/Batches.lean) · [Reproduce the experiments](../experiments/scales.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
