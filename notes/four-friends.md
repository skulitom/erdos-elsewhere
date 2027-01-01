# Four callers in a loop

**EE-092 · Extremal graph theory**

> **There are 2^d people, each starting with a different fact. Each round pairs everyone for calls, and each pair shares everything known so far. If everyone knows all facts after d rounds, d ≥ 2, must the graph joining people who ever called one another contain a cycle on four distinct vertices?**

## The doubling bound has an equality case

Follow one fact. In each round choose whether to keep it where it is or to cross the current call. This gives $2^d$ possible paths, counting different strings of choices separately. Reaching all $2^d$ people forces all endpoints to be distinct. The route that always stays put is therefore the only route back to the source.

A repeated call would give a second return route. So would a triangle. Start at the endpoint of the earliest edge that allows the next edge to be taken second. Traverse all three in chronological order and wait in every other round.

## How a square survives

The four calls of a square need not go around it in time order. At eight people the familiar schedule uses the three coordinate flips of binary labels. It gives the cube with six squares. Keep the first two rounds and change the last one as follows.

| Round | Pairs |
| --- | --- |
| 1 | 0–1, 2–3, 4–5, 6–7 |
| 2 | 0–2, 1–3, 4–6, 5–7 |
| 3 | 0–4, 1–6, 2–7, 3–5 |

After round two each group of four knows its own facts, so any perfect pairing across groups finishes the job. This one leaves just four squares. The script counts them by choosing two opposite vertices and two common neighbors, then dividing by two for the two diagonals.

## Further reading

[Some Minimum Gossip Graphs](https://onlinelibrary.wiley.com/doi/10.1002/net.3230230416) asks how few edges suffice for fast gossip. We ask what small subgraph the calls force.

[Lean statements and supporting proofs](../Calls/Squares.lean) · [Reproduce the experiments](../experiments/calls.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
