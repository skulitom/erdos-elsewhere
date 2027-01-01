# How long can the closing loops be?

**EE-348 · Geometric inequalities**

> **A snake is a sequence of distinct closed unit grid squares with two squares sharing an edge exactly when consecutive. For every pair of squares meeting only at a corner and more than two steps apart, add their index difference to S. Is 6S ≤ n² for every snake of n squares?**

## A weighted version of hole counting

At each cut between consecutive squares, count the extra [corner contacts](snake-boundary.md) between the two pieces. A contact spanning $j-i$ moves crosses that many cuts. Summing over the cuts gives $S$.

For ENNWNWWSSE, the last square makes contacts with squares 0 and 4, using zero-based indices. The sum is $10+6=16$. A contact at a standard bend would span two steps and has been excluded.

## Near the proposed coefficient

For the [burst family](snake-burst.md) with $n=3k+10$, the experiment finds

$$ n^2-6S=\begin{cases}6k+43& k\text{ odd},\\6k+64& k\text{ even}.\end{cases} $$

These linear deficits would make the leading coefficient sharp. Counting contact ends gives a looser starting point. Except for the two ends, each square participates in at most one contact. A matching on a line of $n$ positions can span as much as $\lfloor n^2/4\rfloor$ by joining opposite ends. Any improvement must exploit the geometry.

## Further reading

[Topology and Geometry of Crystallized Polyominoes](https://arxiv.org/abs/1910.10342) studies geometric efficiency when the number of holes is prescribed.

[Lean statements and supporting proofs](../Snakes/Span.lean) · [Reproduce the experiments](../experiments/snakes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
