# How many can one rule save?

**EE-437 · Local algorithms**

> **Binary hats form a ring of any size at least 2r+1. Each player sees r neighbors on each side in order and uses the same deterministic rule to guess their own hat simultaneously. For r ≥ 1 put s = floor(r/2). Is the greatest fraction guaranteed correct on every coloring and every allowed ring exactly s/(2s+2)?**

## Turn a rule into a directed graph

Make a vertex for each binary word of length $2r$. A word of length $2r+1$ gives an edge from its prefix to its suffix. Give the edge weight one for a correct guess at the middle position and zero otherwise. A ring is a closed walk. A short cycle can be repeated until the ring has the required size.

Consequently the guaranteed fraction is the least mean edge weight of a directed cycle. For a proposed fraction $a/b$, replace each weight $w$ by $bw-a$ and look for a negative cycle.

## Reading the tables

Order the visible bits from left to right, omitting the middle. Read them as an unsigned binary integer, first bit most significant. Bit number $j$ of the rule integer, counting from the least significant at zero, is the guess on input $j$.

At radius two the integer `0x8e8e` guarantees one quarter. At radius one the two constant rings force the guesses on 00 and 11. The alternating ring then defeats everyone.

## Further reading

[The hat guessing number of graphs](https://arxiv.org/abs/1812.09752) studies the simultaneous hat game on graphs. Here one rule must work at every position and size.

[Lean statements and supporting proofs](../Hats/Fractional.lean) · [Reproduce the experiments](../experiments/hats.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
