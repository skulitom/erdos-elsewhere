# Choose the first parcel

**EE-192 · Cyclic packing**

> **For m ≥ 1, place 2m parcels of positive integer sizes around a ring. They can be paired so that each pair sums to the bin capacity B. Can we always choose a starting point so that First Fit, reading clockwise once, uses at most 4m/3 bins?**

## A small obstruction

First Fit processes the parcels in the given order. Each parcel goes into the earliest opened bin with enough remaining space. Open a new bin only when all the earlier bins reject it. A bin that fills exactly is allowed. The Lean model keeps the list of loads in opening order.

The ring $2,8,5,6,4,5$ has a perfect packing at capacity 10 using $(2,8),(5,5),(6,4)$. Reading from the first 2 instead gives loads $10,9,6,5$. The first 5 takes the 4 that would have completed the bin holding 6. Changing the start changes the loads but never the count.

## A bound that ignores the start

Take any promised pairing and look at the singleton bins after First Fit. Both partners cannot be singletons, since the second arrival could have joined the first. So there are at most $m$ singleton bins. If their number is $s$, the remaining $2m-s$ items use at most $(2m-s)/2$ more bins. This gives $m+s/2\le3m/2$.

For the search one can identify rotations, but not arbitrary permutations. A reverse traversal generally corresponds to a different instance.

## Further reading

[First Fit bin packing, a tight analysis](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.STACS.2013.538) gives background on the worst-case behavior of the underlying placement rule.

[Lean statements and supporting proofs](../Pockets/Rings.lean) · [Reproduce the experiments](../experiments/pockets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
