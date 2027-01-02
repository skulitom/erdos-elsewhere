# Two breaks in alternation

**EE-507 · Extremal matrix products**

> **Let A = ((1,1),(0,1)) and B = ((1,0),(−1,1)). Score a word by the absolute trace of its matrix product. For k ≥ 1 and h ≥ 2, alternate 2k runs of A with 2k runs of B, beginning with A. For each letter use k runs of length L = h+1 and k of length S = h. Is the maximum score attained by the run lengths LL(SL)ᵏ⁻¹SS(LS)ᵏ⁻¹?**

## Two kinds of alternation

The letters alternate by runs. Now try to alternate the *lengths* of those runs too. The obstruction is immediate. Starting the lengths with $L$ would give every $A$ run the long length. The proposed repair puts two long runs together, then halfway round the circle puts two short ones together.

At $k=2$, $h=2$ there are $\binom42^2=36$ schedules. Repeating the best arrangement for $k=1$ gives $33223322$ and score 167. The repaired alternation $33232232$ achieves 178. The $A$ lengths are $3,2,2,3$ and the $B$ lengths are $3,3,2,2$. These are both clumped when viewed separately, just as in [EE-506](pulse-lengths.md).

## A numerical fingerprint

For $h=2$ the proposed scores begin $13,178,2477$. They obey a short recurrence. If $s_k$ denotes that score, then

$$s_{k+2}=14s_{k+1}-s_k-2.$$

Indeed the two repeated pairs in the formula give determinant-one matrices $C(2)C(3)$ and $C(3)C(2)$ of trace four, in the notation of [EE-505](pulse-fast.md). Their eigenvalues are $2\pm\sqrt3$, so $s_k$ is a linear combination of a constant and two reciprocal geometric progressions whose ratios sum to 14. The three scores determine the additive term. The question is whether the entire upper envelope follows this same recurrence.

## Further reading

[Joint spectral radius, Sturmian measures, and the finiteness conjecture](https://arxiv.org/abs/1501.03419) provides background on how extremal matrix products can depend on ordering.

[Lean statements and supporting proofs](../Pulses/Breaks.lean) · [Reproduce the experiments](../experiments/pulses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
