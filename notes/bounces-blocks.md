# How far ahead is the opening block?

**EE-577 · Arithmetic billiards**

> **Place p equally spaced marks numbered from zero around a circle. Frame r consists of the chords from rj to (r+1)j modulo p, one for each j = 1,…,p−1. Crossing requires four distinct alternating endpoints. For prime p ≥ 7 use frames 1 through (p−3)/2. Sum the numbers of unordered crossing pairs in each of the first k frames and subtract the sum for frames i+1 through i+k. Is the minimum over positive i,k with i+k ≤ (p−3)/2 equal to (p−1)(p+5)/72 for p ≡ 1 mod 12, (p−3)/4 for p ≡ 7 mod 12 and (p−5)/6 otherwise?**

## Take the same leg of every trajectory

Fire a ray from mark zero toward each other mark. Specular reflection keeps the step along the boundary constant. After $r$ reflections, ray $j$ traverses the indicated chord. Frames refer to **reflection counts**, so no synchronization in physical time is assumed.

Frame zero is a fan. Frame $(p-1)/2$ traces parallel chords in pairs, and the frames beyond it repeat the earlier pictures backwards up to relabeling. Keep only the first nontrivial half.

## Sometimes the lead almost vanishes

Let $S(h)$ be the total through frame $h$. The proposed minimum is taken over $S(i)+S(k)-S(i+k)$, symmetric in $i,k$. For 23 marks take $i=3,k=7$. The first three counts sum to 228. Frames eight through ten contribute $80+63+82=225$, leaving a gap of three. The proposal predicts a change from linear to quadratic scale in one residue class.

For each frame write every chord with its smaller endpoint first. Scan in increasing order of first endpoint, breaking ties by decreasing second endpoint. Each earlier second endpoint strictly between the two current endpoints contributes one crossing. The program maintains these counts in a binary indexed tree.

## Further reading

[Billiards, by Serge Tabachnikov](https://num.math.uni-goettingen.de/~summer/tabachnikov_billiardsbook.pdf) introduces circular billiards and the constant angle of a trajectory in Section 2.1.

[Lean statements and supporting proofs](../Bounces/Blocks.lean) · [Reproduce the experiments](../experiments/bounces.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
