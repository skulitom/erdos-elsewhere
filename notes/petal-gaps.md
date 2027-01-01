# Missing coefficients

**EE-327 · Knot invariants**

> **For a permutation of the heights 0,…,2n, use them in traversal order in a (2n+1)-petal knot diagram. Let C be the coefficient of z² in its Conway polynomial. Fix n ≥ 2 and arrange all attainable values of C in increasing order, without repetitions. Are consecutive entries at most n−1 apart?**

## An uneven spectrum

Compute the [signed crossing sum](petal-spirals.md) for every height order with the lowest strand at the start. The sets up through nine petals are

| Petals | Distinct values |
|---:|---|
| 5 | $0,1$ |
| 7 | $-1,0,1,2,3,5$ |
| 9 | $-2,-1,0,1,\ldots,10,12,15$ |

At eleven petals the range runs from $-5$ to $35$. The optional `--eleven` search finds every integer through 25, then 27, 28, 31 and 35. The largest gap is four.

There are only two rooted orders with value 15 at nine petals. At the other end 324 rooted orders realize $-2$. Counting how many different knot types they represent is a separate problem.

## A path that would suffice

If one could walk from a minimum diagram to a maximum diagram with each successive change in $C$ at most $n-1$ in absolute value, every gap would have to obey the same bound. A walk need not visit all intermediate values or increase monotonically. A uniform bound on arbitrary exchanges of consecutive heights is already too much to hope for, as [EE-326](petal-switch.md) shows.

## Further reading

[Invariants of Random Knots and Links](https://arxiv.org/abs/1411.3308) derives the signed crossing-pair formula for the Casson invariant in the Petaluma model.

[Lean statements and supporting proofs](../Petals/Missing.lean) · [Reproduce the experiments](../experiments/petals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
