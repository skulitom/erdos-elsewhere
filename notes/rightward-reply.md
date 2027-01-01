# One beat ahead

**EE-285 · Stopping times**

> **Race two different binary words on one stream of independent fair coin tosses. The first contiguous occurrence wins. Require both words to have m zeros and m ones. For m ≥ 2, if the opening word x has two consecutive equal bits in linear order, is its unique strongest reply obtained by moving the last bit to the front?**

## Convert the waiting time to a finite score

Let $C(x,y)$ add $2^j$ whenever the last $j$ bits of $x$ equal the first $j$ of $y$, for positive $j$. Put $S(x,y)=C(x,x)-C(x,y)$. The chance that $y$ appears before $x$ is

$$\frac{S(x,y)}{S(x,y)+S(y,x)}.$$

For example $x=001101$ and $y=100110$ have scores 62 and 34. The reply wins with probability $31/48$. The five-bit overlap from $y$ into $x$ helps the reply because it lowers the second score.

## Why exclude alternating openings?

Rotating $010101$ by one step gives its complement. A fair coin cannot distinguish those two targets, so they tie. Yet $100101$ wins against $010101$ with probability $41/64$. This also illustrates why a reply need not be a rotation under the balance constraint.

## Further reading

[The Number of Optimal Strategies in the Penney-Ante Game](https://arxiv.org/abs/2107.06952) studies optimal replies without the restriction to balanced patterns.

[Penney’s Game Odds From No-Arbitrage](https://arxiv.org/abs/1904.09888) derives odds from overlapping prefixes and suffixes.

[Lean statements and supporting proofs](../Races/Reply.lean) · [Reproduce the experiments](../experiments/races.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
