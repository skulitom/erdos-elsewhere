# Can two patterns tie twice?

**EE-288 · Random pattern matching**

> **Two distinct binary words, each with m zeros and m ones for m ≥ 1, race to appear first as a contiguous block in the same sequence of independent tosses with probability p of a one. If they have equal chances at two distinct biases in (0,1), must they have equal chances for every bias there?**

## A tie away from one half

Take $x=0110$ and $y=1100$. Replace the fair-coin overlap weight in [EE-285](rightward-reply.md) by the reciprocal probability of the matching prefix. In the usual waiting-time argument, a new unit stake starts at each beat on one fixed target. A surviving stake is multiplied by the reciprocal probability of each correct bit. At the stopping time the surviving stakes correspond to the overlaps. Comparing the two target strategies cancels the expected number of starting stakes.

Multiply the difference $S(x,y)-S(y,x)$ by $p^m(1-p)^m$. For the two words above it becomes $(1-p)(2p^2-1)$. Thus the reply $y$ goes from underdog to favorite as $p$ passes $1/\sqrt{2}$.

## A sufficient test

Put $t=p/(1-p)$ and multiply the scaled difference by $(1+t)^{2m}$. A matching block of length $j$ with $u$ ones now contributes $t^{m-u}(1+t)^j$, with the appropriate sign. Two identical full-word terms cancel. If the remaining polynomial vanishes identically we have a permanent tie. Otherwise one sign change suffices by Descartes' rule of signs. The experiment tests the coefficients with integer arithmetic.

## Further reading

[Penney’s Game Odds From No-Arbitrage](https://arxiv.org/abs/1904.09888) derives odds from overlapping prefixes and suffixes.

[Lean statements and supporting proofs](../Races/Bias.lean) · [Reproduce the experiments](../experiments/races.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
