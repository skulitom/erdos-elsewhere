# How much does the smallest slip cost?

**EE-594 · Stability of discrete variance**

> **Put integers on an n by n chessboard, n ≥ 2, with a change of at most one along each king move. Let V be the variance at a uniform square and B = (n²−1)/12. Must V equal B or satisfy n⁴(B−V) ≥ n²(n−2)+1?**

## One lowered corner

Give each square its column number from 0 to $n-1$. Lower the top right entry by one. No move violates the constraint.

Write $N=n^2$, $S$ for the sum and $Q$ for the sum of squares. The integer score is $NQ-S^2$. Lowering a value $v$ by one costs

$$N(2v-1)-2S+1.$$

For the ramp, $v=n-1$ and $2S=N(n-1)$. The cost is $N(n-2)+1$. This example makes the proposed gap exact.

## Is there anything in between?

The [sorting argument](kings-cube.md) preserves the complete histogram. In each transfer state retain the **two largest distinct** sums of squares for the same last row and total sum. Any continuation adds the same amount to both. Retaining just one could discard the true runner-up in a state shared with the maximum.

At sides five through nine the differences of the top two scores are $76,145,246,385,568$. Integrality is essential since real-valued boards can interpolate continuously.

## Further reading

[On the spread of random graphs](https://arxiv.org/abs/0902.1156) uses maximum variance of a Lipschitz function as a graph invariant. Here the graphs are deterministic and include diagonal moves.

[Lean statements and supporting proofs](../Kings/Runner.lean) · [Reproduce the experiments](../experiments/kings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
