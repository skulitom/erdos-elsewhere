# The next tails-up trap

**EE-045 · Coin-turning games**

> **Coins 1 through n start tails up except coin n. On a turn choose a heads-up coin i and a positive integer d with 2d < i. Turn i tails up and flip either coin i−d alone or both i−d and i−2d. No legal move loses. Is there an absolute constant C such that after each losing size m another losing size lies in [2m, 2m+C]?**

## The first surprise

The losing sizes through 80000 are

`1, 2, 4, 8, 16, 32, 64, 130, 261, 522, 1044, 2091, 4183, 8366, 16735, 33472, 66948`.

A move at $i$ is possible only with room for both earlier positions, **even if only one gets flipped**. From $m<i<2m$ take $d=i-m$ and flip only $m$. Thus every losing size forces a whole interval of winning sizes. The endpoint $2m$ is just out of reach of this argument.

## A table for exponentially many positions

Let $g(i)$ be the least missing nonnegative integer among

$$ g(i-d),\quad g(i-d)\mathbin{\mathrm{xor}}g(i-2d),\qquad 1\le d<i/2. $$

Assign a position the bitwise xor of the entries for its heads. Turning any coin over toggles its contribution. A move always changes the xor, since the contribution removed at $i$ differs from both options for every allowed $d$.

Conversely, for a nonzero xor $X$, pick a head whose value has the top bit of $X$ set. Then $g(i)\mathbin{\mathrm{xor}}X<g(i)$ is an available option by the least-missing rule. Playing it makes the new xor zero. The binary integer with a one at each head strictly decreases on every turn, so there are no draws.

## Cross-check

The script also solves every starting pattern on the first twelve coins directly. Lean checks small entries, the legal distance for a move back to $m$, and why an option of value zero excludes zero as the next value.

## Further reading

[Turning Turtles](https://web.mit.edu/Sp.268/www/2010/handout.pdf) gives context for coin-turning games in which the rightmost coin changed must show heads. Here distance and the extra flip are linked.

[Lean statements and supporting proofs](../Moves/Coins.lean) · [Reproduce the experiments](../experiments/moves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
