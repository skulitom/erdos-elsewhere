# A penalty for consecutive drifts

**EE-385 · Splitting integrators**

> **A word uses m drifts D and m kicks K in any order. With real step t, D sends (q,p) to (q+tp,p) and K sends it to (q,p−tq). Let k count cyclic occurrences of DD, including overlaps, and A count four-position subsequences alternating between letters. For m ≥ 1 is 12(A+k(m−k)) ≤ m²(m²−1), with equality achievable for every 0 ≤ k ≤ m/2?**

## A trace coefficient counts patterns

Multiplying the drift and kick matrices approximates a rotation through time $mt$. Each factor has the form $I+tN$ with $N^2=0$. In a trace expansion a nonconstant term must alternate letters, including between its last and first factors. Thus

$$ \operatorname{tr} M(t)=2-m^2t^2+At^4+\cdots. $$

The fourth coefficient of $2\cos(mt)$ is $m^4/12$. The perfectly alternating schedule has $A=m^2(m^2-1)/12$. The proposed extra loss $k(m-k)$ distinguishes schedules with the same first-order time.

## Equality witnesses

Try $(DK)^{m-2k}(DDKK)^k$. With $m=6,k=2$ this reads DKDKDDKKDDKK. Its two alternating subsequence types have counts 73 and 24. Their sum is 97, eight below the alternating value of 105. Taking the word cyclically matters for counting DD, while subsequences always use increasing positions in the displayed word.

## Further reading

[On the linear stability of splitting methods](https://www.damtp.cam.ac.uk/user/na/NA_papers/NA2006_08.pdf) studies matrix polynomials and the stability of splitting schemes.

[Lean statements and supporting proofs](../Kicks/Fourth.lean) · [Reproduce the experiments](../experiments/kicks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
