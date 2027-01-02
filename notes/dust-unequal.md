# A quarter turn in the residues

**EE-416 · Self-similar measures**

> **Start with a unit mass interval. At every depth j split every interval into a left third and the remaining two thirds. At each new cut u put a jump of height 3⁻ʲ. Through depth d let D(n) be the sum of 9⁻ʲ{nu}(1−{nu}) over those cuts, where braces mean fractional part. Among 1 ≤ n < 3ᵈ coprime to 3, are the minimizers precisely 4n ≡ ±1 and the maximizers precisely 2n ≡ ±1 modulo 3ᵈ for every d ≥ 1?**

## A nonuniform staircase

Interpret the starting interval as the probability axis of a Cantor law that chooses its left branch with probability $1/3$. Every parent of mass $w$ gives a left child of mass $w/3$ and a right child of mass $2w/3$. The jump locations at depths one and two are $1/3$ and then $1/9,5/9$.

For a fixed $d$ multiply $D(n)$ by $81^d$. A cut at $u=b/3^j$ contributes the integer

$$ 81^{d-j}r(3^j-r),\qquad r=nb\bmod 3^j. $$

At depth two the three costs up to reflection are 190, 184 and 196, for $n=1,2,4$. At the next depth the minimum still has a representative at 7 while the maximum moves to 13.

## A possible recursion

Lifting $n$ to the next modulus gives three candidates with unchanged earlier residues. Choosing the best lift greedily is attractive. But to justify it one needs to compare the newest level with *all* the earlier near misses.

## Further reading

[Optimal quantization for nonuniform Cantor distributions](https://arxiv.org/abs/1512.00379) studies nonuniform branch weights in Cantor approximation.

[Lean statements and supporting proofs](../Dust/Unequal.lean) · [Reproduce the experiments](../experiments/dust.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
