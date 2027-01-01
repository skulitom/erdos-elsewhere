# How small can a square be with short steps?

**EE-229 · Commutative algebra**

> **In a two-variable monomial ideal, write the minimal generators as exponent pairs, starting on the y-axis and ending on the x-axis. Each step increases x by 1 or 2 and decreases y by 1 or 2. If there are n ≥ 3 generators, must the square have at least 4n/3 + 1 minimal generators?**

## Short steps leave a trace

Use the digits $0,1,2,3$ for the four possible (rise in $x$, drop in $y$) pairs $(1,1),(1,2),(2,1),(2,2)$ in that order. To multiply, add exponent pairs and discard repetitions and every point dominated coordinatewise by a smaller one.

Consecutive surviving points of the square still have horizontal gaps at most two. In a representation of the left point as a sum, advance a summand that is not yet at the right endpoint. Its height drops, so some survivor farther right occurs within two units. This already gives at least $n$ survivors since the doubled width is at least $2(n-1)$.

## Why this fraction?

Take $3(201)^k3$ with $D=4(k+1)$. All $3k+3$ generators have total degree at least $D$. Those exactly on the line of degree $D$ have horizontal coordinates

$$0,\quad 2,6,10,\ldots,D-2,\quad D.$$

Their pair sums hit every even number from $0$ to $2D$. Adding an endpoint covers the class $2\bmod 4$, while two interior entries and the two doubled endpoints cover the multiples of four. Every product of higher degree lies above one of these points, since an odd horizontal coordinate can be rounded down by one. The square therefore has exactly $D+1$ corners.

## Further reading

[Monomial ideals with tiny squares](https://arxiv.org/abs/1801.07672) shows how small squares can be for unrestricted generators in two variables.

[Lean statements and supporting proofs](../Stairs/Short.lean) · [Reproduce the experiments](../experiments/stairs.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
