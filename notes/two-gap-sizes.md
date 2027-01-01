# Changes of side

**EE-082 · Oscillation theory**

> **Let a real polynomial of degree n ≥ 3 have n distinct real roots with consecutive gaps of length one or two. For each neighboring pair of gaps score one if their critical points lie strictly on opposite sides of their respective midpoints. Must twice the total score be at most n−1?**

## Count adjacent reversals

For roots $x_0<\cdots<x_{n-1}$ the logarithmic derivative is

$$ F(t)=\frac{P'(t)}{P(t)}=\sum_{j=0}^{n-1}\frac1{t-x_j}. $$

It decreases strictly from positive infinity to negative infinity in each gap, so it has one zero there. At the midpoint the two neighboring terms cancel. A positive value puts the critical point to the right of the midpoint, a negative value to the left. Lean uses the sum directly.

For roots $0,1,2,4,6,7,8$ the midpoint signs, written as sides, are LLRLRR. The critical point in $(2,4)$ lies to the right of 3. The one in $(4,6)$ lies to the left of 5. The two exterior transitions add two more switches.

With gaps $1,1,1,2,2,2,2,1,1,1$ the word is LLLRLRLRRR. Its five changes achieve equality. A critical point exactly at its midpoint scores zero against either neighbor. We never remove such a gap or join the two gaps on either side of it.

## An integer sign test

Translate the first root to zero. For a midpoint $m$ all numbers $2m-2x_j$ are nonzero integers of absolute value less than $4n$. Multiplying the sum of their reciprocals by the least common multiple of $1,\ldots,4n$ leaves an integer with the same sign as $F(m)$. This handles exact ties. Reflection reverses the word and exchanges the two signs, preserving the score.

## Further reading

[Differentiation Evens Out Zero Spacings](https://arxiv.org/abs/math/0310252) explores how differentiation changes the spacing of zeros. Our score uses the side of the midpoint in the original gaps.

[Lean statements and supporting proofs](../Turning/Signs.lean) · [Reproduce the experiments](../experiments/turning.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
