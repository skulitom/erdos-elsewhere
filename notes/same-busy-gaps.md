# Every gap equally busy

**EE-183 · Enumeration of sorting networks**

> **Choose uniformly among all shortest adjacent-swap reversals of n cards, for even n. Let p(n) be the probability that every gap is used exactly n/2 times. Does p(n)^(1/n²) tend to a limit strictly between zero and one?**

## A perfectly even reversal

Start with the cards $0,1,\ldots,n-1$. A digit $j$ means swap the cards in places $j$ and $j+1$, counting from zero. Use exactly $N=n(n-1)/2$ moves and finish in reverse order. Every pair must cross, so this length forces every pair to cross exactly once. Equivalently every swap exchanges an increasing pair.

For $n=2m$, swap first at every even gap, then at every odd gap. Repeat these two layers $m$ times. Each card travels in a fixed direction until it reaches an end, waits out one layer, then travels the other way. In $n$ layers it has moved $n-1$ times and reaches its reflected position. Each gap is used $m$ times.

The order inside a layer is free, so the construction alone supplies at least $(m!(m-1)!)^m$ distinct words. The full count is at most $(n-1)^N$. These inequalities already keep the proposed root away from zero by the factorial estimate $\log m!=m\log m-O(m)$.

## Counting words without generating them

Track the current row and how often each gap has been used. A useful check for gap $j$ is the sum of the first $j+1$ card labels. Writing $h=j+1$, that sum must increase by exactly $h(n-h)$ from start to finish. Only a swap at that gap changes it, by the positive difference between the two labels. If there are $r$ uses left, the missing increase must lie between $r$ and $r(n-1)$.

The Lean target expresses convergence without taking a root. For every positive $a<c<b$, the probabilities must eventually lie between $a^{n^2}$ and $b^{n^2}$.

## Further reading

[Random Sorting Networks](https://arxiv.org/abs/math/0609538) studies shortest reversals by neighboring swaps and their trajectories.

[The Archimedean limit of random sorting networks](https://arxiv.org/abs/1802.08934) studies limiting trajectories for the unrestricted model.

[Lean statements and supporting proofs](../Bubbles/Balance.lean) · [Reproduce the experiments](../experiments/bubbles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
