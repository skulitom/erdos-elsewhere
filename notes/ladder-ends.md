# Put the long gaps at the ends

**EE-405 · Spanning tree enumeration**

> **A ladder has two parallel paths starting and ending at rungs. Consecutive rungs have gaps 1 or 2, measured in edges along each path. Write cⱼ for the number of spanning trees using exactly j rungs. Given p long gaps and q short ones, does placing ⌊p/2⌋ long gaps first, then all short gaps, then the remaining long gaps minimize every cⱼ simultaneously?**

## One deletion between selected rungs

Start with two paths of the same length. The rung edges join corresponding vertices at specified positions, including both endpoints. Choose a nonempty set of rungs to include. Between consecutive chosen rungs the two rails must lose exactly one edge. Keeping them all gives a cycle. More deletions would disconnect the graph or leave too few edges. The tails outside the chosen rungs stay intact.

Thus if the chosen positions are $x_1<\dots<x_j$, the number of trees using just these rungs is

$$ \prod_{i=1}^{j-1}2(x_{i+1}-x_i). $$

For 2112 the positions are 0, 2, 3, 4 and 6. With two rungs we add twice the ten pairwise distances, obtaining 56. The counts from one to five rungs are $5,56,176,192,64$.

## An update with two polynomials

Give each rung weight $z$ and call the total tree weight $S$. Keep a second polynomial $H$ equal to the weight of trees using the last rung, divided by $z$. Initially $S=z$ and $H=1$. Adding a gap $g$ and a new rung changes them to

$$ H'=H+2gS,\qquad S'=S+zH'. $$

The extra $2g$ choices come from the newly available rail edges after the last previously chosen rung. The Lean statements use these updates on coefficient lists. The experiment also checks the subset formula directly on small ladders.

## Further reading

[Probability on Trees and Networks](https://rdlyons.pages.iu.edu/prbtree/book_corr.pdf) gives background on uniform spanning trees and electrical networks.

[Lean statements and supporting proofs](../Ladders/Ends.lean) · [Reproduce the experiments](../experiments/ladders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
