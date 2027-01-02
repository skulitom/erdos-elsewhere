# What are two prices worth?

**EE-569 · Information design**

> **One buyer has each value 1 through n and buys one unit if the price is at most their value, gaining the difference. In each group a seller posts the lowest positive integer price maximizing price times sales. For n ≥ 3, is the largest possible total buyer gain over partitions into at most two groups within n/2 of 41n²/200?**

## Which seven tenths buy?

With nine buyers give one seller values $1,2,3,4,6,9$ and the other $5,7,8$. Their lowest best prices are 3 and 5. The gains add to $10+5=15$.

Measure prices and quantities in units of $n$, money in units of $n^2$. Ignore terms of order $1/n$ for a moment. Write $r,s$ for the two sales quantities in order of increasing price, $z=r+s$. Raising a price one tick loses at most one buyer. Hence each price is at least its quantity in the limit. Also the lower price is at most $1-z$, so $r\le 1-z$.

Total sold value is at most $z-z^2/2$. Total revenue is at least $1/4$ by posting the uniform price in both groups, and at least $r^2+s^2$. Up to $z=7/10$ the first bound suffices. Beyond it use $(1-z)^2+(2z-1)^2$ for the second. Both envelopes meet at $41/200$. Making the two buyers' groups work at **every competing price** is the issue.

## How the search avoids listing subsets

For fixed prices $a\le b$ and sales counts $r,t$ in unscaled units let $X_i$ count buyers in the first group worth at least $i$. Pin $X_a=r$ and $X_b=n+1-b-t$. Impose

$$iX_i\le ar-[i<a],\qquad i(n+1-i-X_i)\le bt-[i<b].$$

Push the upper bounds backward with drops of at most one and forward by monotonicity. The largest possible sequence must also meet the two pins and the lower bounds. It maximizes gain, since the variable part is $\sum_{i=a+1}^b X_i$. Values above $b$ supply a fixed triangle of additional gain.

## Further reading

[The Limits of Price Discrimination](https://pubs.aeaweb.org/doi/10.1257/aer.20130848) studies feasible surplus pairs when a market can be divided into segments. Here whole buyers must be assigned.

[Lean statements and supporting proofs](../Prices/Two.lean) · [Reproduce the experiments](../experiments/prices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
