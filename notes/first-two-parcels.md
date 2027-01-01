# Exchange the first two

**EE-191 · Online packing**

> **For positive integer parcels of size at most B placed by First Fit into bins of capacity B, can exchanging just the first two arrivals ever change the final bin count by more than one?**

## The first disagreement

First Fit processes the parcels in the given order. Each parcel goes into the earliest opened bin with enough remaining space. Open a new bin only when all the earlier bins reject it. A bin that fills exactly is allowed. The Lean model keeps the list of loads in opening order.

At capacity 4, after 2 then 3, the parcel of size 1 goes into the bin with 2. Both bins then have load 3, so the final 2 needs a new bin. After 3 then 2, that same 1 completes the first bin and the last 2 completes the second.

If $x+y\le B$, then after the first two arrivals the only bin has load $x+y$ in either order. A common continuation gives identical states. Even when $x+y>B$, the run stays equivalent up to exchanging the first two bin names until a parcel fits in both. A parcel that fits in neither cannot make either old bin more attractive.

The program advances two lists of loads together. It merges a pair of states only when both ordered load lists agree with a pair already being tested at the same depth. It checks every continuation by a positive size through the capacity.

## Further reading

[Anomalous behavior in bin packing algorithms](https://www.sciencedirect.com/science/article/pii/0166218X88900698) considers how changes to an input can unexpectedly increase the bin count.

[Lean statements and supporting proofs](../Pockets/Exchange.lean) · [Reproduce the experiments](../experiments/pockets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
