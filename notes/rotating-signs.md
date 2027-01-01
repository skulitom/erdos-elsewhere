# A flat half-turn

**EE-118 · Complex polynomials**

> **Are there absolute constants C ≥ c > 0 and arbitrarily large even n with a word of n signs such that for each of its first n/2 cyclic shifts, including shift zero, the resulting polynomial has squared magnitude between cn and Cn everywhere on the unit circle?**

## Why a full circuit fails

Write $P_s$ for the polynomial beginning at position $s$. Then

$$ zP_{s+1}(z)=P_s(z)+a_s(z^n-1). $$

For $|z|=1$ the two sides of the comparison, $zP_{s+1}$ and $P_s$, are at most two apart. If both have magnitude strictly greater than one everywhere, the straight segment between them avoids zero. The two curves wind around zero the same number of times. Thus the winding number of $P_{s+1}$ is one less than that of $P_s$.

This cannot happen for $n$ consecutive transitions, since $P_n=P_0$. For a half-turn to work, the first polynomial must have at least $n/2-1$ zeros inside the unit disk, counted with multiplicity, by the argument principle.

## Sampling can be optimistic

The word `++--++-+----` has length twelve. Over its first six shifts and 32 equally spaced angles the smallest squared magnitude is about 1.387. Using 1,024 angles drops the observed minimum below 0.227. Either sample gives only an upper bound on the true minimum.

Lean proves the coefficient identity and invariance of magnitudes at the $n$th roots of unity. In particular those roots alone cannot detect deterioration under rotation.

## Further reading

[Flat Littlewood polynomials exist](https://annals.math.princeton.edu/2020/192-3/p06) gives two-sided control for a single signing at each degree.

[Lean statements and supporting proofs](../Keys/Rotation.lean) · [Reproduce the experiments](../experiments/keys.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
