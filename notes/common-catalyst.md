# One helper for everyone

**EE-331 · Catalytic majorization**

> **Write X ≼ Y if their decreasing rearrangements have equal totals and every prefix sum of X is at most its counterpart in Y. Let ⊗ list all pairwise products with multiplicity. For each N consider all positive integers a,b,c,d satisfying d+2 ≤ b, b+2 ≤ a ≤ 2b, a+4 ≤ c ≤ N, a² ≤ bc and ad ≤ b². Put X=(c−2,a+2,b−1,d+1) and Y=(c,a−1,b+1,d). Can one common nonempty list Z of positive integers of length at most N^C make X⊗Z ≼ Y⊗Z for all these choices, for an absolute C and every N ≥ 2?**

## Simultaneous repair

The second prefix of $X$ exceeds that of $Y$ by one. For $N=12$, consider the parameters $(5,3,9,1)$ and $(6,3,12,1)$. The first accepts ratios $[5/3,9/5]$ while the second needs exactly 2, by the [two-entry criterion](small-catalyst.md). Yet the list $(2,3,4,6)$ repairs both, and the experiment checks it on every case up to that budget.

## A construction that grows too fast

For every ratio in a [covering menu](catalyst-menu.md) choose a two-entry list realizing it. Tensor all these lists. Once a comparison holds, taking products with any further positive list preserves it. To see this, the sum of the largest $k$ entries of a concatenation of scaled copies is the maximum over allocations of $k$ among those copies. Every allocation obeys the same prefix inequality.

Thus a menu of size $m$ supplies one helper of length $2^m$. Can one avoid multiplying out all the choices? An entry repeated many times still counts that many times.

## Further reading

[Necessary and Sufficient Conditions for the Trumping Relation](https://arxiv.org/abs/0707.0444) characterizes when some finite catalyst exists.

[Lean statements and supporting proofs](../Catalysts/Common.lean) · [Reproduce the experiments](../experiments/catalysts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
