# A skyline in paper

**EE-066 · Discrete geometry**

> **A row of unit panels starts one layer thick. One move turns over the first or last k columns onto the adjacent k, moving all their layers, for any positive integer k at most half the current width. Given any nonempty list of positive integers, can some strip be folded to have exactly those column heights in order, multiplied by a single positive integer?**

## Two different obstructions

Seen edge-on, the strip traces a walk on the integers. Each unit panel goes one step left or right. A vertical line through the middle of a column is crossed an odd number of times exactly when the two endpoints of the walk are on opposite sides of it. Thus the odd columns form an interval, possibly empty. Heights $(1,2,1)$ already violate this test.

If only the ratios matter, doubling is an attractive first move. It makes every height even. The experiment finds all attainable profiles from strips of lengths $2,4,\ldots,14$. Among doubled positive lists of those total lengths the sole miss is

$$ (2,4,2,4,2). $$

## Four copies work

Start with 28 unit panels. In order, fold from the right by $6,1,2$ and then from the left by $1,2,1,6,4$. Just before the last fold the heights are

$$ (2,2,2,2,2,6,2,6,4). $$

This gives $(4,8,4,8,4)$. Lean checks the moves, including their admissibility. To achieve a constant height $h$ across $w$ columns, fold the leftmost $w$ columns over the next $w$ repeatedly, starting from $hw$ panels.

## A way to search backward

Label the target columns with distinct letters. Prepending a reversed prefix or appending a reversed suffix undoes one possible fold. Search for a word whose letter counts have the desired ratio. A successful derivation supplies a forward recipe by reversing its list of moves. At any fixed multiplier this is a finite search. The question allows unbounded multipliers.

## Further reading

[Folding a Paper Strip to Minimize Thickness](https://arxiv.org/abs/1411.6371) examines thickness costs for given creases. Here the crease pattern is free and the target is a prescribed height ratio.

[Lean statements and supporting proofs](../Folds/Profile.lean) · [Reproduce the experiments](../experiments/folds.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
