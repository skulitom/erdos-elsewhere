# A square-root number of breaks

**EE-458 · Asymptotic combinatorics**

> **For a binary word of length n, let C(d) count ordered pairs of d-element position sets whose separate deletions leave identical words. Include pairs of a set with itself. For each fixed d ≥ 2 let M(n,d) be the minimum C(d) over words of length n. Does (M(n,d)−binom(n,d))²/n^(2d−1) tend to 8/((d−1)!(d−2)!)?**

## A sparse-repeat heuristic

Suppose $r$ isolated repeats break a word into roughly equal alternating stretches. Replacing one deleted bit by its equal neighbor suggests about $2r n^{d-1}/(d-1)!$ extra ordered pairs. Sliding a deleted adjacent pair along an alternating stretch suggests about $n^d/(r(d-2)!)$ more.

Set $r=t\sqrt n$. After dividing by $n^{d-1/2}$ the proposed leading terms are

$$ \frac{2t}{(d-1)!}+\frac{1}{t(d-2)!}. $$

The balance is at $t=\sqrt{(d-1)/2}$. Squaring the minimum gives the target.

## Why not just add?

A pair of deletion sets can admit several descriptions of this kind. Nearby losses can also cause shifts larger than two. An argument needs both a way to avoid double counting on arbitrary inputs and a bound for all other coincidences on the [balanced trial words](trace-double.md).

## Further reading

[The Input and Output Entropies of the k-Deletion/Insertion Channel](https://arxiv.org/abs/2202.03024) studies conditional entropies of deletion and insertion channels. The collision counts here use multiplicities of surviving words.

[Lean statements and supporting proofs](../Traces/Fixed.lean) · [Reproduce the experiments](../experiments/traces.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
