# A card left waiting

**EE-181 · Extremal sorting networks**

> **For every sufficiently large n can we reverse n cards by exactly n(n−1)/2 adjacent swaps so that every stretch of floor(2n/3)+1 swaps involves every card?**

## Follow the empty stretch

Start with the cards $0,1,\ldots,n-1$. A digit $j$ means swap the cards in places $j$ and $j+1$, counting from zero. Use exactly $N=n(n-1)/2$ moves and finish in reverse order. Every pair must cross, so this length forces every pair to cross exactly once. Equivalently every swap exchanges an increasing pair.

Over a stretch of moves a card sits still exactly when its place goes untouched. We can thus inspect the gaps being used, without keeping a separate clock for every label. A window of $b$ swaps touches at most $2b$ places. In particular, when $n\ge3$ a run of at least $\lceil n/2\rceil-1$ idle moves is unavoidable.

This is the eight-card example, split after each seven swaps for readability.

```text
1243061 2540613 2506143 5062143
```

Every window of six swaps covers all the places. At least one window of five does not.

The finite search maintains the row of labels and the age of every place since its last swap. A step resets two ages to zero. To reject a branch early, look ahead $t$ steps. If more than $2t$ places will exceed the budget without a reset during those steps, the branch cannot succeed.

## Further reading

[Random Sorting Networks](https://arxiv.org/abs/math/0609538) studies shortest reversals by neighboring swaps and their trajectories.

[Lean statements and supporting proofs](../Bubbles/Idle.lean) · [Reproduce the experiments](../experiments/bubbles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
