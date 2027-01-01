# Does shuffling help?

**EE-190 · Random-order algorithms**

> **Fix any list of positive integer parcel sizes and shuffle the labeled parcels uniformly. If First Fit can take each parcel in a bin of capacity B, is its expected bin count at capacity B+1 always at most its expected count at B?**

## The same seven labels

First Fit processes the parcels in the given order. Each parcel goes into the earliest opened bin with enough remaining space. Open a new bin only when all the earlier bins reject it. A bin that fills exactly is allowed. The Lean model keeps the list of loads in opening order.

In the listed order $13,15,3,18,11,9,9$ the loads change from $(27,24,27)$ at capacity 27 to $(28,21,20,9)$ at capacity 28. The two nines are separate parcels. Vary their positions independently.

| Bins at 27 | Bins at 28 | Labeled orders |
| ---: | ---: | ---: |
| 3 | 3 | 2518 |
| 3 | 4 | 34 |
| 4 | 3 | 658 |
| 4 | 4 | 1830 |

The expected counts are $17608/5040$ and $16984/5040$. One list permits both signs, but the orders with an improvement more than compensate for those with an increase.

In the Lean target the common denominator cancels. Inserting the next labeled item at every position generates the required multiplicities even for equal sizes. The larger search instead counts each distinct size order once. Each size order has the same number of labelings, a product of factorials.

## Further reading

[Best Fit Bin Packing with Random Order Revisited](https://arxiv.org/abs/2012.00511) studies random arrival order for a related placement rule. The rule here scans bins in their opening order.

[Lean statements and supporting proofs](../Pockets/Shuffle.lean) · [Reproduce the experiments](../experiments/pockets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
