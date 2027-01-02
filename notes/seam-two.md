# How far apart should two swaps be?

**EE-517 · Square-tiled surfaces**

> **Number p squares cyclically from 0, where p ≥ 5 is prime. Let v swap 0 with 1 and x with x+1, fixing the rest, with 2 ≤ x ≤ ⌊p/2⌋. Count shifts t modulo p for which i ↦ v(i)+t modulo p is a single cycle. Is the maximum 2⌊p/3⌋, attained by x = ⌊p/2⌋?**

## A horizontal ring with a seam

Glue the right edge of each square to the next square's left edge, and glue the top of $i$ to the bottom of $v(i)$ by translation. Cross one top seam, then walk $t$ squares right. The return to square labels is $i\mapsto v(i)+t$. For seven squares these are the numbers of circuits in order of increasing shift.

| Swap starts | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0, 2 | 5 | 3 | 1 | 3 | 3 | 1 | 3 |
| 0, 3 | 5 | 3 | 1 | 1 | 1 | 1 | 3 |

## Chords in tour order

For $t\ne0$ put $s=t^{-1}$ modulo $p$. In the original circuit $0,t,2t,\ldots$, the two swapped pairs occupy positions $(0,s)$ and $(xs,xs+s)$. Switching their successors leaves one circuit exactly when the two chords cross. In terms of the shorter circular distance $\|u\|$ from $u$ to zero, this is

$$\|xs\|<\|s\|.$$

For $x=(p-1)/2$, look only at $1\le s\le(p-1)/2$ and double by symmetry. Every even $s$ works. For odd $s$, the left side is $(p-s)/2$, so we need $3s>p$. Counting gives the claimed lower bound. Can any other separation beat this count?

## Further reading

[Cutting sequences on square-tiled surfaces](https://arxiv.org/abs/1605.05659) studies routes on surfaces assembled from squares. Here we follow one permutation for each integral shift.

[Lean statements and supporting proofs](../Seams/Two.lean) · [Reproduce the experiments](../experiments/seams.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
