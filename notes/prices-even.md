# When do two tied prices force the exact number of copies?

**EE-571 · Discrete information design**

> **Take r whole buyers of each integer value 1 through n. Partition them freely, allowing copies to go to different groups. In each group the seller picks the lowest positive integer price maximizing price times the number with value at least that price. Each such buyer gains value minus price and the rest gain zero. For n = 2m and m ≥ 1, is m(m+1)/2 the smallest positive r that permits total buyer gain rm²?**

## Two prices tie everywhere

At the [surplus ceiling](prices-loss.md) every buyer must be served. Both $m$ and $m+1$ yield uniform revenue $rm(m+1)$. If either could be beaten in any one group, the total would be too high. So group revenue must be a multiple of both consecutive integers.

A group with value one charges one. Its size equals its revenue, at least $m(m+1)$. To prevent a profitable increase to two, at least half of this group must be ones. This proves the lower bound.

For $m=2$ use $(1,1,1,2,3,3)$ and $(2,2,3,4,4,4)$. Both groups tie at prices two and three. In the first group price one ties too.

## Checking an assignment

Merge groups posting the same price, which preserves optimality and sales. A row posting $p$ with revenue $A_p$ needs $A_p/p$ buyers worth at least $p$. Its $k$-th highest value must be at most $\lfloor A_p/k\rfloor$, or quoting this value would do better.

These constraints give slots with allowed intervals $[p,\lfloor A_p/k\rfloor]$. Sweep values upward, filling available slots in order of earliest upper endpoint. Swapping two assignments proves the greedy choice is safe. The experiment first searches over revenues, then fills the slots and independently recomputes all posted prices and gains.

## Further reading

[The Limits of Price Discrimination](https://pubs.aeaweb.org/doi/10.1257/aer.20130848) studies feasible surplus pairs when a market can be divided into segments. Here whole buyers must be assigned.

[Lean statements and supporting proofs](../Prices/Even.lean) · [Reproduce the experiments](../experiments/prices.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
