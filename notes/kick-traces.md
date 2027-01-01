# How many words share a trace?

**EE-387 · Matrix polynomials**

> **A word uses m drifts D and m kicks K in any order. With real step t, D sends (q,p) to (q+tp,p) and K sends it to (q,p−tq). For m ≥ 1 can at most 2m² distinct words have the same matrix trace for every real t? Count rotations, reversals and letter exchanges separately whenever the strings differ.**

## A pair outside the obvious symmetries

```text
DDDDKDKKDKKDDKKK
DDDDKKDKDDKKKDKK
```

Both traces are

$$ 2-64t^2+276t^4-312t^6+96t^8. $$

Rotating or reversing a word, or exchanging D and K everywhere, preserves the even alternating counts. The experiment checks that these operations do not take the first word to the second. Each generates 64 distinct strings under those operations. This yields 128 words for a single polynomial.

## A finite equality test

By the [matrix expansion](kick-fourth.md) the coefficient of $t^{2j}$ is $(-1)^j$ times the total number of alternating subsequences of length $2j$, taking the constant term to be two. A balanced word of length $2m$ has no other nonzero coefficients. The Lean question therefore uses a list of unsigned counts. These counts do not specify the entire update matrix.

## Further reading

[On the linear stability of splitting methods](https://www.damtp.cam.ac.uk/user/na/NA_papers/NA2006_08.pdf) studies matrix polynomials and the stability of splitting schemes.

[Lean statements and supporting proofs](../Kicks/Traces.lean) · [Reproduce the experiments](../experiments/kicks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
