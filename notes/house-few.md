# The fewest legal histories

**EE-510 · Quota sequences**

> **In d labeled districts with positive integer populations totaling m, a seat order names one recipient of each of m successive seats. At every prefix of length t a district of size a must have ⌊ta/m⌋ or ⌈ta/m⌉ seats. For every m ≥ d ≥ 3, is the number of valid orders minimized by some population vector with at least d−2 entries equal to one?**

## A little less concentration can help

For populations $1,1,4$, halfway through the six seats the largest district has exactly two. One small district must appear in each half. Choose which comes first and its position, then the other one's position, for $2\cdot3^2=18$ orders. At $1,2,3$ the largest district must appear once in every consecutive pair starting at positions 1, 3 and 5. Only 16 orders survive all three districts' constraints.

At $1,1,2,4$ the largest district again gets one seat in each aligned pair. The district of size two gets one seat in each half. Choose the four positions for the largest district in $2^4$ ways, then the positions for the next district in $2^2$ ways, then assign the singletons in two ways. This gives $128$. In contrast $1,1,1,5$ allows $180$.

## Keeping the labels while counting

For $k$ districts of equal population, their seat counts at a fixed time differ by at most one. If together they hold $qk+r$ seats, exactly $k-r$ can be next within that group. The next quota test may rule out this choice too. Thus one may count by the totals in the different population classes, multiplying each permitted transition by the number of eligible labels. The script checks these counts against direct enumeration on small instances.

The test is strict after clearing denominators. The integers allowed for district size $a$ and count $u$ are precisely those with $|mu-ta|<m$. At the last step this forces $u=a$.

## Further reading

[In This Apportionment Lottery, the House Always Wins](https://arxiv.org/abs/2202.11061) studies random allocations with quota and monotonicity guarantees. Here every complete order counts once.

[Lean statements and supporting proofs](../Houses/Few.lean) · [Reproduce the experiments](../experiments/houses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
