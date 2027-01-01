# Knots that pass twice through a stack

**EE-397 · Random knots and permutation classes**

> **Choose uniformly a permutation of heights 0,…,2n sorted by two stack passes. In each pass read left to right, popping all smaller top cards to the output before pushing the next card, then empty the stack. Use the original permutation in traversal order in a (2n+1)-petal knot diagram. If C is the coefficient of z² in its Conway polynomial, does E[C]/n^(3/2) tend to a finite strictly positive limit?**

## A shuffle with a topological cost

Apply the [stack pass](stack-circle.md) twice and keep a deck precisely if the result is increasing. Return to the original deck and draw the [petal diagram](petal-spirals.md), reading the entries as the heights of successive visits to its one multiple crossing. We count a deck once, even when it sorts early. Rotations are separate candidates and need not all qualify.

At seven petals the decks 2514036 and 1420536 both qualify. Their signed counts are 5 and $-1$. The negative tail matters for an average of $C$.

| Petals | Decks | Sum of $C$ | Mean divided by $n^{3/2}$ |
| ---: | ---: | ---: | ---: |
| 5 | 91 | 8 | 0.03108 |
| 7 | 1,938 | 417 | 0.04141 |
| 9 | 49,335 | 18,231 | 0.04619 |
| 11 | 1,402,440 | 764,662 | 0.04877 |
| 13 | 42,975,796 | 31,750,097 | 0.05027 |

## Enumerating without visiting every permutation

Remove the smallest card. It could never have caused another card to pop, and when on top it leaves before the next larger arrival. Erasing it therefore commutes with a pass, hence with two passes. Start with a shorter qualifying deck, increase all its heights by one and try inserting zero in every gap. Keep only the decks that still qualify. Every accepted deck has one parent.

The experiment evaluates the signed quadruple sum from EE-325, including the cases where crossings share a visit. For the faster generation, insert zero only where the part already popped by the first pass is strictly decreasing. Exactly then no card has yet come out of the second pass and zero will come out first. Use `--petals 13` with NumPy for the long enumeration. Five values motivate the proposed normalization but do not rule out a different exponent.

## Further reading

[Invariants of Random Knots and Links](https://arxiv.org/abs/1411.3308) derives the signed crossing count used here for the Casson invariant.

[Fertility Monotonicity and Average Complexity of the Stack-Sorting Map](https://arxiv.org/abs/2003.05935) studies the stack map and its iteration.

[Lean statements and supporting proofs](../Confluence/Stacks.lean) · [Reproduce the experiments](../experiments/confluence.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
