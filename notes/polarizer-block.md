# A strip falls out

**EE-409 · Extremal optics**

> **Split a quarter turn into n nonnegative gaps summing to 1. A gap x transmits C(x) = cos²(πx/2) and transmissions multiply. An adversary merges any k consecutive gaps into one of their sum, where 2 ≤ k < n. Is the greatest guaranteed transmission attained by repeating a period of k gaps, the first n mod k of size a and the rest of size b, with a ≥ b, stopping at n?**

## A quarter turn in stages

The input and output axes are perpendicular. A missing internal sheet replaces its two neighboring turns by their sum. Lose $k-1$ neighboring sheets and the affected stretch has $k$ gaps.

Take seven gaps. A candidate against the loss of two sheets looks like

$$ a,\ b,\ b,\ a,\ b,\ b,\ a,\qquad 3a+4b=1. $$

Every one of the five windows leaves precisely $C(a)^2 C(b)^2 C(a+2b)$. Equal spacing would also make all five attacks alike. Moving some angle from the four $b$ positions to the three $a$ positions reduces the merged angle.

## Why this particular period?

Write $n=qk+s$. The first $s$ residues occur $q+1$ times and the others occur $q$ times. Under the period restriction one can average within each class by concavity of log cosine. The difficulty is justifying the period itself. A weighted average over the windows might give a sharp upper bound, but ordinary uniform weights undercount the end positions.

## Further reading

[Classical and Quantum Analysis of Light Transmission Through Polarizing Filters](https://arxiv.org/abs/2409.16520) discusses transmission through sequences of polarizers.

[Lean statements and supporting proofs](../Polarizers/Block.lean) · [Reproduce the experiments](../experiments/polarizers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
