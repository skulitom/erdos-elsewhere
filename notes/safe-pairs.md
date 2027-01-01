# Opening with pairs

**EE-286 · Minimax probability**

> **Race two different binary words on one stream of independent fair coin tosses. The first contiguous occurrence wins. Require both words to have m zeros and m ones. The opener chooses a word and the opponent sees it before choosing a reply. For m ≥ 4, are the only openings minimizing the strongest reply’s win probability the word made of floor(m/2) copies of 0011 followed by 01 if m is odd, and its bitwise complement?**

## Short openings can be misleading

At four or six bits the alternating pattern is a safest choice. At eight bits, $01010101$ can lose with probability $169/256$, while $00110011$ keeps every reply at or below $119/188$. The conjecture continues the latter pattern in pairs, always maintaining balance.

## Two searches with different force

The complete search maximizes over every reply to every opening. Beyond twelve bits the experiment uses just the one-step rotation against each nonalternating opening, and the word $1001$ followed by alternating pairs against the alternating word beginning with zero. Complementation covers the other half.

That gives a lower bound on each opening's worst loss. It leaves the possibility of a still better reply to the suggested opening. The [rotation question](rightward-reply.md) would make the restricted test exact for nonalternating words.

## Further reading

[The Number of Optimal Strategies in the Penney-Ante Game](https://arxiv.org/abs/2107.06952) studies optimal replies without the restriction to balanced patterns.

[Lean statements and supporting proofs](../Races/Defense.lean) · [Reproduce the experiments](../experiments/races.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
