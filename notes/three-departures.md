# How many stops fit?

**EE-155 · Extremal network design**

> **For every positive integer d can we connect d²+d+1 ordered stops by forward links so every earlier stop reaches every later one in at most two links and no stop has more than d departures?**

## No room for duplicates

Number the stops $0,\ldots,n-1$. Install a link $i\to j$ only for $i<j$. Every adjacent pair needs its own link, since no stop lies strictly between them. For a more distant pair, one stop between them can serve as the transfer.

From zero at most $d$ stops can be reached directly and at most $d^2$ via a transfer. At equality, all departures from the first $d$ direct destinations must land at new, mutually distinct stops.

Here is one construction at $d=3$. Include each adjacent link, then add the destinations in the table.

| From | Additional destinations | From | Additional destinations |
| --- | --- | --- | --- |
| 0 | 4, 8 | 6 | 8, 9 |
| 1 | 3, 7 | 7 | 10, 12 |
| 2 | 5, 9 | 8 | 11, 12 |
| 3 | 6, 11 | 9 | 11, 12 |
| 4 | 6, 10 | 10 | 12 |
| 5 | 7, 8 | 11 | none |

From zero the direct stops are 1, 4 and 8. Their outgoing lists are $(2,3,7)$, $(5,6,10)$ and $(9,11,12)$. They cover every remaining stop exactly once.

The example was found by an integer optimization search. The published experiment and the Lean certificate check its properties directly, without a solver.

## Further reading

[Transitive-Closure Spanners](https://arxiv.org/abs/0808.1787) studies directed graphs that preserve reachability using short paths.

[Lean statements and supporting proofs](../Express/Departures.lean) · [Reproduce the experiments](../experiments/express.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
