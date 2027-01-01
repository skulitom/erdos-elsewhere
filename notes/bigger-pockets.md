# Three rises in one packing curve

**EE-189 · Sensitivity of First Fit**

> **Can arbitrarily long lists of n positive integer parcels, largest size M and smallest at least M/6, have at least c n different integer capacities B in [M,2M) where First Fit uses more bins at B+1 than at B, for some absolute c > 0?**

## Keep the queue fixed

First Fit processes the parcels in the given order. Each parcel goes into the earliest opened bin with enough remaining space. Open a new bin only when all the earlier bins reject it. A bin that fills exactly is allowed. The Lean model keeps the list of loads in opening order.

Try this queue of nineteen parcels.

```text
5 5 21 5 19 12 19 11 16 14 11 25 27 10 28 9 16 18 21
```

| Capacity | Bins before | Bins after adding one unit of capacity |
| ---: | ---: | ---: |
| 30 | 11 | 12 |
| 41 | 8 | 9 |
| 51 | 6 | 7 |

At capacity 30, the 21 cannot join the first two fives. It starts a bin. At 31 it fills the first bin exactly. That earlier success changes which bins are open for the rest of the list.

## Where to look for a rise

Compare capacities $B$ and $B+1$ until the first decision changes. At that step, the arriving parcel and all the parcels already in the newly accepting bin sum to exactly $B+1$. So the positions of possible rises are constrained by the parcel sizes. Under the lower bound on sizes, even the enlarged bin holds at most twelve parcels. Many such sums do not change the final count.

## Further reading

[Anomalous behavior in bin packing algorithms](https://www.sciencedirect.com/science/article/pii/0166218X88900698) considers how changes to an input can unexpectedly increase the bin count.

[Lean statements and supporting proofs](../Pockets/Capacity.lean) · [Reproduce the experiments](../experiments/pockets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
