# Pivots in a circle

**EE-216 · Circulant matrices**

> **Start with a nonsingular n by n matrix whose first row consists of signs ±1 and whose successive rows shift one place to the right cyclically. If each Gaussian elimination step uses an entry of largest absolute value as pivot, is every pivot magnitude at most n, regardless of tie choices?**

## A four-row test

In [complete pivoting](a-costly-tie.md) the first step may choose any sign. Here all rows are rotations of the same word. Consider

```text
+++-
-+++
+-++
++-+
```

Each pair of rows agrees twice and disagrees twice. Choosing the upper left pivot at each stage gives the trace $1,2,2,4$, including the full size as a pivot. Lean checks the circular order, signs and trace.

## A finite search with a tie rule

Multiplying the whole matrix by $-1$ keeps the absolute values and hence every choice of a largest pivot. Set the first sign to $+1$ and enumerate the remaining $2^{n-1}$ possibilities. At each stage choose the first maximum in row-major order. Discard matrices that run out of nonzero pivots before the last step.

The question quantifies over **every** way of breaking ties. A violation in this search would suffice. Success for a given size does not rule out another path at the same size.

## Further reading

[A new upper bound for the growth factor in Gaussian elimination with complete pivoting](https://arxiv.org/abs/2312.00994) discusses general real inputs.

[Entry growth in Gaussian elimination](https://arxiv.org/abs/2608.19189) gives more recent results on the unrestricted problem.

[Lean statements and supporting proofs](../Pivots/Circular.lean) · [Reproduce the experiments](../experiments/pivots.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
