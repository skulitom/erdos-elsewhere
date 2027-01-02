# A period with two extra chords?

**EE-580 · Discrete billiards**

> **Number n ≥ 3 equally spaced marks around a circle from zero. Fix r ≥ 1 and draw the chords from rj to (r+1)j modulo n for 1 ≤ j < n. Let W(n,r) be the largest number crossing pairwise, requiring four distinct alternating endpoints per pair. For each fixed r, is W(n+4r+2,r) = W(n,r)+2 for all sufficiently large n?**

## Vary the table, keep the bounce count

The chord through ray $j$ has midpoint angle, up to a possible half turn, proportional to $(2r+1)j$. This suggests testing periods built from $2r+1$. A family near a diameter can be built from consecutive $j$ close to $n/2$. In a symmetric window of width just under $n/(2r+1)$, the two endpoint blocks stay disjoint and each advances in order. This explains the proposed increment.

## Long transients

For $r=1,2$ no failures occur in the tested range. For $r=3,4,5$ the last observed starting sizes where the rule fails are 41, 98 and 233. From size 233 to 255, frame five goes from width 23 to 24. Each size is recomputed by [cutting at every possible anchor](bounces-crowds.md).

Composite sizes matter. The endpoints of different rays can coincide even on the same side of the anchor, so ties in an increasing subsequence must be handled strictly.

## Further reading

[Billiards, by Serge Tabachnikov](https://num.math.uni-goettingen.de/~summer/tabachnikov_billiardsbook.pdf) introduces circular billiards and the constant angle of a trajectory in Section 2.1.

[Lean statements and supporting proofs](../Bounces/Period.lean) · [Reproduce the experiments](../experiments/bounces.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
