# About turn

**EE-182 · Reduced words**

> **Reverse n ≥ 3 cards in exactly n(n−1)/2 adjacent swaps. A turn occurs when a card moves in the opposite direction to its previous move, ignoring idle time. Are there at most n! different swap sequences with (n−1)(n−2)/2 turns?**

## At most one turn per repeated gap

Start with the cards $0,1,\ldots,n-1$. A digit $j$ means swap the cards in places $j$ and $j+1$, counting from zero. Use exactly $N=n(n-1)/2$ moves and finish in reverse order. Every pair must cross, so this length forces every pair to cross exactly once. Equivalently every swap exchanges an increasing pair.

Whenever a card turns, it crosses back over the same gap it last crossed. No intervening swap could have used that gap without moving the card. Thus turns can occur only at repeated gaps. If both cards turned at one swap, both would still be in place from the previous use of that gap. They would cross a second time, which is impossible.

Every gap has to be used, since the set of labels to its left must change. This leaves at most $N-(n-1)$ turns.

## A word with many turns

For five cards take 0123 210 12 1. In general, move the smallest card to the right end, then move the largest to the left end, and continue alternately on the remaining interval. When the sweeping direction reverses, the new sweep travels back across previously used gaps. At each of its steps it meets a card last pushed the other way by the preceding sweep. Thus every repeated gap gives a turn.

The program stores the latest movement direction of the card currently in each place, using a third symbol for a card that has never moved. At a state it keeps the largest attainable remaining score and adds the counts from all children reaching that score.

## Further reading

[Random Sorting Networks](https://arxiv.org/abs/math/0609538) studies shortest reversals by neighboring swaps and their trajectories.

[Lean statements and supporting proofs](../Bubbles/Turns.lean) · [Reproduce the experiments](../experiments/bubbles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
