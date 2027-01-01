# The weakest edge of a cycle

**EE-287 · Nontransitive probability**

> **Race two different binary words on one stream of independent fair coin tosses. The first contiguous occurrence wins. Require both words to have m zeros and m ones. For m ≥ 3 choose three distinct words and play three separate races, second against first, third against second, first against third. Is the maximum possible minimum of those three win probabilities at most 5/9, with equality exactly when 3 divides m?**

## Three separate races

Start with $001101$. The word $010011$ beats it with probability $5/9$. The word $110100$ beats that one with probability $29/52$, and the opening word beats the last with the same probability. The cycle is scored by its weakest edge.

The same construction with each six-bit block written twice gives a cycle of strength $5/9$ at length twelve. Is a multiple of six in the word length essential to reach that value?

## Search in descending order

Give the arrow from $x$ to $y$ the probability that $y$ beats $x$, computed by the [overlap formula](rightward-reply.md). Insert arrows of weight above one half from strongest to weakest. Each time an arrow arrives, intersect the outgoing neighbors of its head with the incoming neighbors of its tail. The first nonempty intersection identifies an optimal triangle, since all its edges have already appeared.

## Further reading

[Penney’s Game Odds From No-Arbitrage](https://arxiv.org/abs/1904.09888) derives odds from overlapping prefixes and suffixes.

[Lean statements and supporting proofs](../Races/Triangle.lean) · [Reproduce the experiments](../experiments/races.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
