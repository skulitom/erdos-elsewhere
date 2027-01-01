# How far can the glue reach?

**EE-265 · Topological combinatorics**

> **Match the 2n labeled sides of a polygon in pairs, gluing paired sides in opposite directions to form an orientable surface. A pair's span is the smaller cyclic distance between its two labels. Among diagrams of genus g with 2g ≤ n and n ≥ 1, is the largest total span n² minus the sum of ⌊s²/2⌋ over a division of n into 2g+1 nonnegative group sizes s differing by at most one?**

## From a matching to a surface

Label the sides from $0$ to $2n-1$ and let $p$ be the map to the mate. On following a vertex identification one goes to $p(i)+1$ modulo $2n$. If this map has $v$ cycles, the glued polygon has $v$ vertices, $n$ edges and one face, so its genus is $(n+1-v)/2$.

## Spending a handle

Write the same $n$ letters twice. Reverse the order within each of $2g+1$ consecutive blocks in the second copy only. Inside a block the chords are nested. Between two blocks every chord crosses every chord of the other block. In a block of size $s$ the distances lost from the antipodal span are $|s-1-2i|$ for $0\le i<s$, totaling $\lfloor s^2/2\rfloor$.

For $n=5$ and $g=1$ the word ABCDEBADCE gives spans $4,4,4,4,5$. The count of vertices after gluing is four. Can a diagram without this block structure keep the same genus and lose fewer than four units of span?

## Further reading

[Genus Ranges of Chord Diagrams](https://arxiv.org/abs/1410.6148) explores topological information carried by paired positions on a circle.

[Lean statements and supporting proofs](../Handles/Spans.lean) · [Reproduce the experiments](../experiments/handles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
