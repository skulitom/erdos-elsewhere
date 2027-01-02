# Which two frames have exceptionally large crossing families?

**EE-578 · Extremal geometry**

> **Place p equally spaced marks numbered from zero around a circle. Frame r consists of the chords from rj to (r+1)j modulo p, one for each j = 1,…,p−1. Crossing requires four distinct alternating endpoints. Let W be the largest number of chords that cross pairwise in one frame. For prime p ≥ 29 and 1 ≤ r ≤ (p−3)/2, is W > 2⌈(p−1)/10⌉ exactly when r = 1 or r = (p−3)/2?**

## One set, all pairs

At $p=29$ take rays 10 through 19 in the first frame. Their first endpoints are consecutive and the ten other endpoints appear in the same cyclic order after them. Thus ten chords cross pairwise. In the last allowed frame $r=13$, rays $7,19,17,15,14,11,9$ give seven. The cutoff is six.

The two exceptional pictures have simple descriptions. The first connects $x$ to $2x$. In the last, $r=-3/2$ and $r+1=-1/2$ modulo $p$. Reverse the chords to see $x$ joined to $3x$.

## Cut at one chord

Fix a member of the desired family. Each companion has one endpoint on each open arc. Order the first endpoints clockwise. Their mates on the second arc must also appear clockwise. The largest family containing the fixed member is one plus a longest strictly increasing subsequence, sorting equal first endpoints by decreasing mate. This handles ties without letting a shared mark count as a crossing.

## Further reading

[Billiards, by Serge Tabachnikov](https://num.math.uni-goettingen.de/~summer/tabachnikov_billiardsbook.pdf) introduces circular billiards and the constant angle of a trajectory in Section 2.1.

[Lean statements and supporting proofs](../Bounces/Crowds.lean) · [Reproduce the experiments](../experiments/bounces.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
