# A geometric law for card pairs?

**EE-236 · Random discrete structures**

> **Interleave A = (n+1,…,2n) and B = (1,…,n) in order, keeping the number of A cards at least that of B cards in every prefix. Regard the deck as a permutation from positions to labels. For a uniform legal deck let X count cycles of length two. For every fixed r ≥ 1, does the probability that X ≥ r tend to 4^(−r) as n grows?**

## A pair must cross the cut

Only cards from the high packet point forward, and only cards from the low packet point backward. Each transposition therefore consumes one of each. For $n=3$ the five possible words have pair counts

| Word | AAABBB | AABABB | AABBAB | ABAABB | ABABAB |
| --- | --- | --- | --- | --- | --- |
| Pairs | 3 | 1 | 0 | 0 | 0 |

So even two pairs force a third here.

## One more pair

The Catalan counts for decks of successive sizes have ratio tending to four. If one extra transposition could be inserted in an essentially unique way, one would expect a factor $1/4$ per required pair. Insertion near a return to zero could violate the floor. The guess gives a limiting probability $3/4$ of no pairs and $3/16$ of exactly one. [EE-234](tail-of-shuffle.md) looks at a different regime where almost every card belongs to a pair.

## Further reading

[The combinatorics of biased riffle shuffles](https://arxiv.org/abs/math/9712240) treats a probabilistic riffle model with biased choices.

[Lean statements and supporting proofs](../Riffles/Pairs.lean) · [Reproduce the experiments](../experiments/riffles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
