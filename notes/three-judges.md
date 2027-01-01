# Three judges and the same gifts

**EE-164 · Hypergraph coloring**

> **Three judges each split 3m gifts into m triples, and no pair of gifts occurs together twice. Can the gifts always be divided equally among three baskets so at least five sixths of the 3m triples have one gift in each basket?**

## An impartial version of the ranking test

Divide each ranking from the top into consecutive blocks of three. If **every** basket could be handed to a judge without falling two behind another basket at any prefix, each complete block would have to use all three baskets. Call such a triple good. Now allow exceptions and count all three judges' good triples together.

For two lists put their triples on opposite sides of a bipartite graph and make each gift an edge joining the two triples containing it. Every vertex has degree three. Any set of left vertices has at least as many neighbors, by counting its edges. Remove a perfect matching, then repeat on the regular graph that remains. The three matchings are the baskets, and all $2m$ triples are good.

## A twelve-gift test

Write X and Y for gifts 10 and 11. Here are the three lists.

| Judge | First | Second | Third | Fourth |
| --- | --- | --- | --- | --- |
| I | 012 | 345 | 678 | 9XY |
| II | 036 | 149 | 27X | 58Y |
| III | 047 | 13Y | 289 | 56X |

The basket string ACB CBA BAC ACB, in gift order, scores $4+4+2=10$. Reaching eleven would require two completely successful lists. In the remaining list, three good triples would use three of each letter, forcing the last triple to be good as well. The program searches all $12!/(4!)^3=34\,650$ balanced strings and finds no perfect score.

## Further reading

[Local rainbow colorings of hypergraphs](https://arxiv.org/abs/2505.07025) discusses a related coloring goal with different rules. Here there is one shared coloring of gifts and a specified family of triples.

[Lean statements and supporting proofs](../Baskets/Judges.lean) · [Reproduce the experiments](../experiments/baskets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
