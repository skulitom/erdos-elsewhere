# The one-second polynomial

**EE-203 · Real-rooted enumeration**

> **Give n ≥ 1 unit masses at sites 0 through n−1 the velocities 0 through n−1 in a uniformly shuffled order. They stick on contact and conserve momentum. Let K be the number of clusters at time 1, after all contacts at that instant. Does the polynomial E[x^(K−1)] have only real zeros?**

## Count the surviving gaps

The clocks in [EE-201](hurry-to-merge.md) give $K-1$ as the number of boundaries whose time is strictly greater than one. Sum $x^{K-1}$ over the permutations. This multiplies the probability polynomial by $n!$ and makes the leading coefficient one. Indeed, to retain every initial gap we need $i+v_i<i+1+v_{i+1}$ everywhere. The only possibility is increasing velocity order.

For $n=4$ the sum is $(x+1)(x^2+10x+1)$. Through five the coefficients count permutations by descents. At six compare the two rows in increasing powers.

| Statistic | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Surviving gaps | 1 | 73 | 336 | 264 | 45 | 1 |
| Descents | 1 | 57 | 302 | 302 | 57 | 1 |

At time four the four-particle sum becomes $x^3+8x^2+10x+5$. Lean verifies both counts at size four and the discriminant computation. Three real roots would give a nonnegative squared product of root differences.

## Grow the table without listing all orders

For each subset of speeds keep counts indexed by the **set of speeds in the first cluster** and the total number of clusters. If the first cluster uses a proper subset $B$, count its internal one-cluster orders and multiply by counts on the complement. Retain only suffixes whose first center, translated right by $|B|$, is strictly larger than the center of $B$. The center is independent of internal order. By the lower hull rule, precisely these concatenations work.

Subtract the resulting counts from the factorial to find the one-cluster entry. Test signs of the finished polynomial on a geometric grid of negative rational arguments. Finding $n-1$ changes certifies all the roots by continuity and degree.

## Further reading

[Inelastic Particle Clusters from Cumulative Momenta](https://arxiv.org/abs/2109.06406) relates cluster formation to slopes of a convex hull.

[Lean statements and supporting proofs](../Rafts/Snapshot.lean) · [Reproduce the experiments](../experiments/rafts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
