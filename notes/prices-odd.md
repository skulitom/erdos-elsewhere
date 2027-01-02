# Is a logarithmic factor enough in odd markets?

**EE-572 · Discrete information design**

> **Take r whole buyers of each integer value 1 through n. Partition them freely, allowing copies to go to different groups. In each group the seller picks the lowest positive integer price maximizing price times the number with value at least that price. Each such buyer gains value minus price and the rest gain zero. For n = 2m − 1, is there a constant C such that every m ≥ 2 admits some positive r ≤ Cm(1 + ⌊log₂ m⌋) giving total buyer gain rm(m−1)?**

## The missing second tie

At the ceiling all buyers are served and every group ties at the uniform price $m$. The revenue of a group is $mk$ for an integer $k\ge1$. Switching everyone to $m+1$ loses just $r$ in total. If $k\le m$, a group loses at least $m+1-k$ because the new revenue is a multiple of $m+1$ no larger than $mk$.

## Why a logarithm appears

Combine all groups charging at most $p$. Let $N$ be their population and $R$ their revenue. At most $2pr$ of their buyers are below $2p$, and at most $R/(2p)$ can be at or above it. Thus $R\le pN\le 2p^2r+R/2$, giving $R\le4p^2r$.

If the next posted price is $q$, these groups contain all values below $q$. Charging $\lfloor q/2\rfloor$ earns at least $r\lfloor q/2\rfloor^2$, so $q\le4p+1$. The same bound works with a terminal $q=2m$. Starting at one, we need order $\log m$ distinct prices below $m^{1/3}$.

If $r<m\log_2 m$, each such group has $k\le4p^2r/m=o(m)$. It consumes at least half of $m$ from the total slack $r$ for large $m$. This already forces $r$ to be at least a constant times $m\log m$. Can the [integer slots](prices-even.md) be filled at that scale?

## Further reading

[The Limits of Price Discrimination](https://pubs.aeaweb.org/doi/10.1257/aer.20130848) studies feasible surplus pairs when a market can be divided into segments. Here whole buyers must be assigned.

[Lean statements and supporting proofs](../Prices/Odd.lean) · [Reproduce the experiments](../experiments/prices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
