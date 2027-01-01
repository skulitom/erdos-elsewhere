# One shortest word on odd dials

**EE-375 · Finite automata**

> **On states 0,…,n−1, A adds 1 modulo n. B adds 1 modulo n only at states 0 and d and fixes the rest. A reset word sends all starting states to one common state. For 1 ≤ d < n/2, is the number of shortest reset words one for odd n and n+1−2d for even n?**

## Why exclude the diameter?

When $2d=n$, either button commutes with rotation by half the dial. Two starts a half-turn apart therefore remain a half-turn apart. Interchanging the two marked states by rotating the coordinate system lets us use the smaller separation in other cases.

Both letters preserve cyclic order, allowing ties. The preimage of an interval of consecutive states is again a cyclic interval, the empty set or the whole circle. This keeps the [backward search](reset-choices.md) small.

## The parity pattern

| $n$ | $d=1$ | $d=2$ | $d=3$ | $d=4$ |
|---:|---:|---:|---:|---:|
| 9 | 1 | 1 | 1 | 1 |
| 10 | 9 | 7 | 5 | 3 |
| 11 | 1 | 1 | 1 | 1 |
| 12 | 11 | 9 | 7 | 5 |

At $n=6,d=2$ one can see the choice by writing the three observed shortest words.

```text
BAAABAAAAABABAAAB
BAAABABAAABABAAAB
BAAABABAAAAABAAAB
```

## Further reading

[Černý Conjecture](https://mathworld.wolfram.com/CernyConjecture.html) introduces the problem of bounding the shortest reset word.

[Lean statements and supporting proofs](../Resetting/Parity.lean) · [Reproduce the experiments](../experiments/resetting.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
