# What is lost when buyers are indivisible?

**EE-570 · Market segmentation**

> **One buyer has each value 1 through n and buys one unit if the price is at most their value, gaining the difference. In each group a seller posts the lowest positive integer price maximizing price times sales. Allow any partition. Is there a constant C such that for every n some partition gives total buyer gain at least ⌊n²/4⌋ − Cn?**

## A ceiling from a single price

Selling to everyone delivers total value $n(n+1)/2$. The seller can always charge the same price everywhere and collect at least $\lfloor(n+1)^2/4\rfloor$. Subtraction gives the ceiling in the question.

Move each unserved buyer to a singleton. The old group sells the same number at its chosen price while no alternative improves. Gain is unchanged. Now every group sells to everyone at its minimum $p$. Comparing with $p+1$ bounds the group size by $p+1$, and its largest value cannot exceed its entire revenue $p(p+1)$.

## A linear loss is unavoidable

Choose $j$ of order $\sqrt n$ with $j(j+1)<\lfloor(n+1)/2\rfloor$. Every group containing a value at most $j$ earns zero at the uniform monopoly price. Collectively these groups earn at least $\lfloor j/2\rfloor^2$ more by being free to post their own prices. Just compare them with a price of $\lfloor j/2\rfloor$. The other groups still cover all the uniform revenue.

The program chooses an efficient group containing the smallest remaining value, then optimizes the rest. At nine the groups $(1,2),(3,4,6,8),(5,7,9)$ give 16, one more than [two groups](prices-two.md) can deliver.

## Further reading

[The Limits of Price Discrimination](https://pubs.aeaweb.org/doi/10.1257/aer.20130848) studies feasible surplus pairs when a market can be divided into segments. Here whole buyers must be assigned.

[Lean statements and supporting proofs](../Prices/Loss.lean) · [Reproduce the experiments](../experiments/prices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
