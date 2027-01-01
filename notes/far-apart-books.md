# Almost opposite pages

**EE-134 · Extremal sequences**

> **Repeat a cyclic list of n books, each appearing twice. Move each requested book to the front. Require both forward distances between appearances of each book to be at least n−h steps. For each fixed h ≥ 0, is the minimum number of requests from the very back in steady state exactly 2⌈n/(h+1)⌉ for all sufficiently large n?**

## The easy construction

Read a cyclic word of length $2n$ with each title appearing twice. The shelf is in order of most recent use. If $r$ distinct other books intervene between two requests for the same book, the second request finds it in position $r+1$, counting from one. Lean records this position at the **start** of the gap. This convention shifts which occurrence gets the number and preserves the histogram.

Read every book once in order. Split that row into consecutive blocks of lengths at most $h+1$, and read the row again reversing each block internally. Every separation is between $n-h$ and $n+h$. A request reaches the back exactly once per block in each half, at the first book of the block in that half. Thus taking as few blocks as possible gives the proposed even count.

## An endpoint bound

Extend the list periodically. Let $f(i)$ be the next position after $i$ occupied by the same title. The actual request **at** $i$ reaches the back precisely when the open interval $(i,f(i))$ contains no complete pair. Indeed, the other gap of that book must contain every other title. Equivalently $f(i)$ is smaller than every later $f(j)$, since a smaller endpoint would lie inside the gap. Use these record indices to cut the period into groups, each ending at the next record.

For a group of size $g$ ending at $b$, the smallest endpoint in the group is $f(b)\ge b+n-h$. All $g$ endpoints are distinct. Subtracting their starting indices gives a group sum of distances at least $g(n-h)+g(g-1)$. The mean distance over the whole period is exactly $n$. Hence $\sum g^2\le 2n(h+1)$ and Cauchy–Schwarz gives at least $2n/(h+1)$ groups.

At $n=6,h=4$ the list `ABACDEDBFCFE` gives three groups. The question asks whether such savings can persist as the list grows at fixed tolerance.

## Further reading

[Predicting Whole-Program Locality through Reuse Distance Analysis](https://www.cs.rochester.edu/~cding/Documents/Publications/pldi03.pdf) uses the number of distinct intervening items as a measure of locality.

[Lean statements and supporting proofs](../Shelves/Misses.lean) · [Reproduce the experiments](../experiments/shelves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
