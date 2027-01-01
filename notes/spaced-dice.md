# How much of the advantage survives?

**EE-269 · Extremal probability**

> **Deal labels 1 through 3n to three fair n-sided dice A, B, C with consecutive labels always on different dice. Call a deal balanced if the numbers of winning face pairs for A over B, B over C and C over A are all equal to a common W. Higher label wins. Does the maximum balanced value of W/n² converge to (2+√5)/8 as n tends to infinity?**

## Deal in pairs

Write the die receiving each successive label. ACBCBABAC gives A the labels $1,6,8$, B the labels $3,5,7$ and C the labels $2,4,9$. Each of the three directed contests has five wins out of nine.

For $n=2m$, group the word into $3m$ consecutive pairs. Each pair misses exactly one letter, and each letter is missed $m$ times. Think of the missing letters as a smaller deal. In the planar walk of [EE-272](area-of-a-deal.md), the two steps in a block sum to the negative of the missing step. The total area differs from that of the smaller word by at most a linear error.

## Why this value?

The proposed constant equals one half plus one quarter of the excess of $(\sqrt5-1)/2$ over one half. Pairing halves the side count and suggests a factor of four in the normalized advantage. This is a heuristic. A proposed construction from a smaller deal must still orient the pairs without matching letters at the seams and must restore exact balance.

## Further reading

[Possible probability and irreducibility of balanced non-transitive dice](https://arxiv.org/abs/2006.12866) investigates possible winning probabilities for balanced triples.

[Balanced Non-Transitive Dice](https://arxiv.org/abs/1602.00969) studies the balance condition without the consecutive-label restriction.

[Lean statements and supporting proofs](../Deals/Advantage.lean) · [Reproduce the experiments](../experiments/deals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
