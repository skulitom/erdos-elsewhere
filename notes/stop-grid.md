# When every mile gets a stop

**EE-436 · Discrete optimization**

> **Begin with the integer gap N and repeatedly split one gap into two positive integers until all are ones. At each stage divide the sum of squared gaps by the minimum possible at the same gap count with total N. Does the least achievable worst ratio tend to 16/15 as N tends to infinity?**

## Two deadlines

Suppose $6$ divides $N$. With $N/3$ gaps let $x$ be the fraction of odd gaps. The even ones differ from the ideal length three by at least one, so the excess ratio is at least $(1-x)/9$.

Every odd gap must have an odd descendant when there are $N/2$ gaps. Those descendants miss the new ideal length two by at least one. Hence the excess ratio is now at least $x/6$. The two bounds balance at $x=2/5$ and give an unavoidable penalty of $1/15$.

## The remaining stages

At $N=30$ the ten lengths can be three twos, four threes and three fours. Split all three fours in half, then split two threes into a one and a two each. The resulting fifteen lengths have exactly four odd members. The two ratios are $96/90$ and $64/60$.

For a search, the best ratio from a multiset is the larger of its current ratio and the least continuation value across its splits. Ignoring the spatial order is safe here because every part can be split independently.

## Further reading

[Inserting Points Uniformly at Every Instance](https://www.jaist.ac.jp/~t-asano/papers/teramoto.pdf) considers sequential insertion on an interval.

[Greedy vector quantization](https://arxiv.org/abs/1409.0732) studies the error of growing finite codebooks.

[Lean statements and supporting proofs](../Stops/Grid.lean) · [Reproduce the experiments](../experiments/stops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
