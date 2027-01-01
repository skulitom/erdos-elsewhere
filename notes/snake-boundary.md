# A path around almost half as many holes

**EE-345 · Extremal geometry**

> **A snake is a sequence of distinct closed unit grid squares with two squares sharing an edge exactly when consecutive. Holes are bounded components of its planar complement. For every real ε > 0 and all sufficiently large n, can an n-square snake have h holes with (n−2h)² ≤ (6+ε)n?**

## Why six appears

Exactly $n-1$ edges are shared, so $2n+2$ unit edges are exposed. Each of the $h$ holes uses at least four. Filling the holes gives area at least $n+h$, so the exterior perimeter is at least $4\sqrt{n+h}$ by counting exposed edges by row and column. Consequently

$$ (n+1-2h)^2\ge4(n+h),\qquad (n-2h)^2+1\ge2n+8h. $$

A family satisfying the question has $h/n\to1/2$, so the second right-hand side divided by $n$ tends to six. The issue is the simultaneous cost of a nearly square exterior, tiny holes and a single path.

## Counting by contact

Record a contact when two diagonal squares touch at a vertex and lie more than two steps apart on the path. An ordinary bend has index gap two and contributes nothing. When adding a square at the end, its intersection with the old union consists of its attaching edge and one isolated vertex for each extra contact. Indeed an occupied neighbor along another edge would violate the path rule. By additivity, the Euler characteristic falls by exactly the number of extra contacts. Starting from one square, this counts every hole.

The 18-square path ENENNWWSWSWWNNENE has four such contacts. Read E, N, W, S as unit moves from the first square. Lean stores the most recent square first.

## Further reading

[Polyominoes with maximally many holes](https://arxiv.org/abs/1807.10231) studies extremal holes without the path restriction.

[Lean statements and supporting proofs](../Snakes/Boundary.lean) · [Reproduce the experiments](../experiments/snakes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
