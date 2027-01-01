# When old neighbors meet

**EE-184 · Timing in reduced words**

> **For every odd n ≥ 3 can we reverse n cards in n(n−1)/2 adjacent swaps so that swaps between labels differing by one occur at exactly equally spaced times, including the first and last swaps?**

## Two kinds of adjacency

Start with the cards $0,1,\ldots,n-1$. A digit $j$ means swap the cards in places $j$ and $j+1$, counting from zero. Use exactly $N=n(n-1)/2$ moves and finish in reverse order. Every pair must cross, so this length forces every pair to cross exactly once. Equivalently every swap exchanges an increasing pair.

Every step uses neighboring **places**. Mark it only when the two **labels** were neighbors at the start. The first swap is automatically marked. So is the last, since it leaves two labels next to one another in the final descending order. There are $n-1$ marked steps and $n-2$ gaps between those marks. Equal spacing would be

$$\frac{N-1}{n-2}=\frac{n+1}{2}.$$

Here is a seven-card word. The first digit in each group is marked.

```text
5432 5431 5423 5401 5234 5
```

The marked label pairs, in order, are 56, 45, 34, 23, 12 and 01. The question does not prescribe that order. The finite search checks the time constraint before following a branch. The same intermediate row always has the same inversion count, so it also fixes the clock.

## Further reading

[Random Sorting Networks](https://arxiv.org/abs/math/0609538) studies shortest reversals by neighboring swaps and their trajectories.

[Lean statements and supporting proofs](../Bubbles/Crossings.lean) · [Reproduce the experiments](../experiments/bubbles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
