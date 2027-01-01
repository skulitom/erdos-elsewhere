# Joining two votes

**EE-223 · Coalition mergers**

> **Shuffle voters of positive integer weights uniformly. At each integer quota from 1 to the total weight let p be the chance that one of two designated voters of weights a and b first reaches the quota. Merge the two into one voter, reshuffle and let r be its pivotal probability. Is the sum over quotas of |p−r| at most min(a,b)?**

## A merger as a move

Assume $a\ge b$. Start with a uniform order. Remove voter $b$ and add its weight to voter $a$. The order of the remaining labels is uniform. Before the move the two designated voters jointly own two quota intervals of lengths $a,b$, as in [EE-221](pivots-by-the-prefix.md). The new interval contains the whole old interval for $a$, extended on the side where $b$ used to be.

Thus at most $2b$ quota positions change their membership in the union. Taking expectations and using the triangle inequality gives $2b$. Can cancellation in the averaging improve this to $b$?

## A nearly sharp family

Take $a=b=1$ and $m$ other voters of weight two. For each $j=0,\ldots,m$ consider quotas $2j+1,2j+2$. In the old order the two units occupy a uniform unordered pair of slots among the $m+2$ positions. The earlier unit wins quota $2j+1$ with probability $2(m+1-j)/((m+1)(m+2))$. The later unit wins $2j+2$ with probability $2(j+1)/((m+1)(m+2))$.

After merging, each quota is won by the merged voter with probability $1/(m+1)$. The total absolute difference becomes

$$\frac{2\sum_{j=0}^m |m-2j|}{(m+1)(m+2)},$$

which tends to one by a Riemann sum. At $m=4$ the value is $4/5$.

## Further reading

[False-Name Manipulations in Weighted Voting Games](https://arxiv.org/abs/1401.3869) examines merging and splitting under power indices.

[Lean statements and supporting proofs](../Quotas/Union.lean) · [Reproduce the experiments](../experiments/quotas.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
