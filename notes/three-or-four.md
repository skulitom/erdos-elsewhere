# Three copies or four?

**EE-332 · Tensor powers**

> **Write X ≼ Y if their decreasing rearrangements have equal totals and every prefix sum of X is at most its counterpart in Y. Let ⊗ list all pairwise products with multiplicity. Take positive integers a,b,c,d with d+2 ≤ b, b+2 ≤ a ≤ 2b, a+4 ≤ c, a² ≤ bc and ad ≤ b². Put X=(c−2,a+2,b−1,d+1) and Y=(c,a−1,b+1,d). Must X⊗k ≼ Y⊗k for at least one of k = 3 and k = 4, where ⊗k denotes the k-fold tensor power?**

## The next power can fail

Every pair in the question admits a [two-entry catalyst](small-catalyst.md). Here we use copies of the original lists themselves. The helpers on the two sides are different. In particular, passing at three copies does not justify appending one more.

| Parameters $(a,b,c,d)$ | $X$ | $Y$ | Three | Four |
|---|---|---|---|---|
| $(8,5,13,3)$ | $(11,10,4,4)$ | $(13,7,6,3)$ | fails | passes |
| $(23,21,27,19)$ | $(25,25,20,20)$ | $(27,22,22,19)$ | passes | fails |

The second pair passes again at five. Any successful power can be repeated a whole number of times, by using the preservation argument in [EE-331](common-catalyst.md) on each side in turn.

## Checking the lists

In Lean the fourth powers have 256 entries and are sorted explicitly. For the larger parameter sweep, the experiment groups products by value. Between consecutive group boundaries on either side the difference in prefix sums is linear in the number of entries taken. Checking both ends therefore checks the whole run.

## Further reading

[Multiple-copy entanglement transformation and entanglement catalysis](https://arxiv.org/abs/quant-ph/0404148) studies the relationship between repetitions and catalysts.

[Lean statements and supporting proofs](../Catalysts/Copies.lean) · [Reproduce the experiments](../experiments/catalysts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
