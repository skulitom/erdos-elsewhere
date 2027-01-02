# How many ladders sound alike?

**EE-407 · Inverse enumeration**

> **A ladder has two parallel paths starting and ending at rungs. Consecutive rungs have gaps 1 or 2, measured in edges along each path. Write cⱼ for the number of spanning trees using exactly j rungs. For k ≥ 1 and 3^k−1 gaps, is the largest number of different gap words with the same full coefficient list (cⱼ) exactly 2^k? Count reversals separately when they differ.**

## An ambiguous pair

The words 12112212 and 12212112 are not reversals. Each has the following counts starting at one rung.

```text
9 360 4104 20496 52832 75264 59648 24576 4096
```

The total is 241385. The [two-polynomial calculation](ladder-ends.md) records the whole list, so equality here persists at every rung weight.

## Hide another choice

Start with the two words 12 and 21. From each current word $w$ produce

$$ w\,1\,w\,2\,w \qquad\text{and}\qquad w\,2\,w\,1\,w. $$

At level $k$ the words have length $3^k-1$. Each parent is recoverable as the first block, and the next digit distinguishes the two children. The experiment confirms that the polynomial stays common through level five. Even proving this pattern for all levels would leave an upper bound to establish.

## Further reading

[Probability on Trees and Networks](https://rdlyons.pages.iu.edu/prbtree/book_corr.pdf) gives background on uniform spanning trees and electrical networks.

[Lean statements and supporting proofs](../Ladders/Echo.lean) · [Reproduce the experiments](../experiments/ladders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
