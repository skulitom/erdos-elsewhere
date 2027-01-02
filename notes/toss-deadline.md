# Paying every face the same

**EE-521 · Exact simulation**

> **Toss a coin with head probability 1/3 independently n times. Assign each word deterministically to one of m ≥ 2 faces or to a retry, making all faces equally likely. Assume (m+1)2ⁿ ≤ 3ⁿ. Let r be the first j with ∑ᵢ₌₀ʲ C(n,i)2ⁱ ≥ m2ʲ. Is the maximum probability of each face 2ʳ⌊3ⁿ/(m2ʳ)⌋/3ⁿ?**

## Words as coins of different denominations

Use units of $3^{-n}$. A word with $j$ tails is worth $2^j$ units, and there are $\binom nj$ such words. We have to fill $m$ equal purses, keeping each word intact.

For six tosses the inventory by increasing weight is $1,6,15,20,15,6,1$. Try eight faces. The total 729 suggests 91 units per face. Only one word is odd, so 91 fails. To give 90 to each face we need at least two units per face from the words worth one or two, but they total just 13. The next possibility is 88. It works, leaving 25 units for a retry.

## The lower bits

If $h$ units per face are possible, then for each $j$,

$$m(h\bmod 2^{j+1})\le \sum_{i=0}^j\binom ni2^i.$$

This follows by ignoring every word worth a multiple of $2^{j+1}$. The inequalities before $r$ force the lowest $r$ bits of $h$ to vanish. Could any later inequality reduce the payout further?

The experiment works down from large words. Whenever it places one into a purse, the number of slots for smaller denominations drops by exactly its weight divided by that denomination. This makes the total slot count independent of placement. The hypothesis on $n$ and $m$ keeps the largest word small enough to be useful.

## Further reading

[Interval Algorithm for Random Number Generation: Information Spectrum Approach](https://arxiv.org/abs/1904.09782) frames a general source-to-target simulation problem. Here the deadline is fixed and a retry is allowed.

[Lean statements and supporting proofs](../Tosses/Deadline.lean) · [Reproduce the experiments](../experiments/tosses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
