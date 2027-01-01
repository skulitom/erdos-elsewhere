# How far apart are two routines?

**EE-284 · Affine permutation distance**

> **Call a length-n word h with entries 0,…,4 legal if its sum is 2n and i ↦ i+hᵢ modulo n permutes the beats 0,…,n−1. One move replaces a consecutive pair a,b, possibly across the cut, by b+1,a−1 if the new word is legal. For every n ≥ 14, can any two legal words be joined in at most 2n moves, with some pair requiring all 2n?**

## Trading destinations

The throws at beats $i,i+1$ land at $i+a,i+1+b$. To swap these two destinations the new heights must be $b+1,a-1$. This preserves total height. To cross the cut, lift the next beat to time $n$ before making the same calculation.

Here is a shortest path at length four. Its very first move crosses the cut.

```text
0404 → 3401 → 3131 → 2231 → 2411 → 2420 → 2330 → 4130 → 4400
```

## A bound that saves searches

Run breadth-first search from the all-twos routine. Let $r$ be the greatest distance found. A second search from a vertex at distance $d$ from the center can only find distances at most $d+r$. Test vertices in decreasing order of $d$, skipping rotations and stopping when this upper bound cannot improve the best pair. The experiment independently counts vertices by closed walks to check connectivity.

The small odd lengths behave irregularly. Lengths five and nine miss $2n$ by two, and thirteen misses it by one. The question puts the cutoff just after that last defect.

## Further reading

[Positroid Varieties: Juggling and Geometry](https://arxiv.org/abs/1111.3660) relates juggling patterns to bounded affine permutations.

[Lean statements and supporting proofs](../Juggling/Exchange.lean) · [Reproduce the experiments](../experiments/juggling.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
