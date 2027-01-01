# Every handoff once

**EE-043 · Eulerian tours**

> **Schedule n workers, n ≥ 3, over a repeating cycle of n(n−1) days, one per day. Each ordered pair of distinct workers must occur exactly once on consecutive days, including the last-to-first handoff. Can every gap between successive duties of the same worker lie between n−3 and n+3 days?**

## The mean is compulsory

Every worker has $n-1$ different outgoing handoffs, hence $n-1$ shifts and a mean cyclic gap of $n$. Exact regularity would give a word of period $n$, repeating one outgoing handoff $n-1$ times. Even before we study spacing, existence follows from the Euler tour theorem since the loopless complete directed graph is connected with equal in-degree and out-degree at every vertex.

## Four workers

Write `ABCDACBDCADB` and connect the end back to the beginning. C occurs on days 2, 5 and 8, so its last gap is six. B encounters the opposite extreme, a gap of two. All twelve handoffs occur once.

## Why six is a useful test

The script finds the following witness at tolerance three.

`012345021354032514205310415243`.

The search extends one day at a time, remembering used handoffs and appearance times. It can introduce workers in the order $0,1,\ldots$ since a relabeling changes no gaps. When a previously seen worker reaches its deadline it must be used immediately. At the end, check the returning handoff and the last gap of each worker. No rotation or reversal assumption is needed.

Lean requires exactly $n(n-1)$ distinct legal transitions, which exhausts the available pairs. It certifies the four-worker witness and its failure at tolerance one. The six-worker lower bound comes from the separate exhaustive search.

## Further reading

[Locally self-avoiding Eulerian tours](https://www.sciencedirect.com/science/article/pii/S0095895618300790) studies avoiding short returns in undirected Euler tours. The roster imposes both a lower and an upper bound in a directed tour.

[Lean statements and supporting proofs](../Rosters/Handoffs.lean) · [Reproduce the experiments](../experiments/rosters.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
