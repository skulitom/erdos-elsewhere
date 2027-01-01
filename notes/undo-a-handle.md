# Can the last handle be removed?

**EE-266 · Surface moves**

> **Match the 2n labeled sides of a polygon in pairs, gluing paired sides in opposite directions to form an orientable surface. A pair's span is the smaller cyclic distance between its two labels. In genus one, can the diagram reach genus zero by swapping neighboring endpoints around the circle without ever raising genus if and only if either now or after one genus-preserving swap there is a chord involved in every crossing? Chords cross when their endpoints alternate.**

## Moving just one end

Label the sides from $0$ to $2n-1$ and let $p$ be the map to the mate. On following a vertex identification one goes to $p(i)+1$ modulo $2n$. If this map has $v$ cycles, the glued polygon has $v$ vertices, $n$ edges and one face, so its genus is $(n+1-v)/2$.

A neighboring swap changes only the crossing status of the two participating chords. If every crossing uses one distinguished chord, slide its endpoint toward its mate. Every crossing still uses that chord. Once the ends are adjacent, there are no crossings left.

## A test that looks one move ahead

ABCABC has three mutually crossing chords, so none belongs to every crossing. Exchanging the first two endpoints leaves two crossings with a common chord. In contrast, ABCDBADC has the four crossings of a complete bipartite graph with two chords on either side, and the search cannot escape genus one.

The script starts at all planar matchings and explores the graph backwards, admitting only genus one thereafter. It then compares the reached set with a direct test for a common chord before or after one allowed move.

## Further reading

[Genus Ranges of Chord Diagrams](https://arxiv.org/abs/1410.6148) explores topological information carried by paired positions on a circle.

[Lean statements and supporting proofs](../Handles/Untangle.lean) · [Reproduce the experiments](../experiments/handles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
