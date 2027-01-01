# Either end of the stack

**EE-314 · Sorting algorithms**

> **A deck is a permutation of 0,…,n−1. Read left to right. Before pushing a card, pop all smaller cards from the top to the output. Empty the stack to the output at the end. A second pass type conjugates this operation by reversing the deck and replacing each x by n−1−x. Can every deck be put in increasing order in at most ⌊2n/3⌋ passes, choosing either type each time?**

## What a change of direction buys

Call the ordinary pass $S$ and its mirror $T$. On the following nine-card deck either operation used alone takes seven rounds. Mixing them gives

$$816543270 \xrightarrow{S} 123456078 \xrightarrow{T} 012345678.$$

The first pass leaves zero deep in the deck but puts the other cards in order. The mirrored pass moves zero directly to the front.

## A harder deck

Try $4503612$. All eight strings of three operations fail. Four ordinary passes work. Since the sorted deck is fixed by both operations, failure at length three rules out shorter strings as well.

For the full search, store the distance of each deck as one plus the smaller distance of its two children, starting at zero for the sorted deck. Each operation strictly decreases the inversion count on an unsorted deck. For the ordinary pass use the predecessor observation in [EE-313](stack-circle.md). Reversing order and complementing labels preserves the inversion count, so it works for the mirror too.

## Further reading

[Defant, Fertility Monotonicity and Average Complexity of the Stack-Sorting Map](https://arxiv.org/abs/2003.05935) studies sorting times and numbers of preimages for the ordinary pass.

[Lean statements and supporting proofs](../Stacks/Compass.lean) · [Reproduce the experiments](../experiments/stacks.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
