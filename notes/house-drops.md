# A district loses a seat

**EE-509 · Hamilton apportionment**

> **Three districts have positive integer sizes a ≤ b ≤ c totaling m. At each assembly size t give each its quota rounded down, then award the remaining seats to the largest fractional remainders, breaking ties in list order. In the m steps from 0 to m seats, is the maximum number of times the first district loses a seat ⌊(m−1)/6⌋ minus 1 if m is 8 or 10 modulo 12 and unchanged otherwise? For m ≥ 5 does taking a = 1 for odd m and a = 2 for even m, with b = c, always attain it?**

## A loss at the fourth seat

For populations $(1,3,3)$ and three seats, the remainders measured in sevenths are $3,2,2$. The allocation is $(1,1,1)$. At four seats the remainders are $4,5,5$ and the allocation is $(0,2,2)$. The first district loses a seat even as its exact quota increases.

Replacing $t$ by $t+m$ adds the population vector to the allocation. Our count therefore covers a full period. To follow the first district alone, set

$$x=ta\bmod m,\qquad y=tb\bmod m,\qquad z=tc\bmod m.$$

There are $(x+y+z)/m$ extra seats. District one gets an extra precisely when fewer than that many of $y,z$ exceed $x$. Equality helps the first district.

## Why look twelve steps ahead?

For $(1,b,b)$ the first district can only hold zero or one. In the middle third of the period it can alternate between them on consecutive steps. For example at $m=13$ it drops at $5\to6$ and $7\to8$. With $a=2$ there are two such windows, and their endpoints interact with parity. The proposed maxima from $m=13$ through $24$ are

$$2,2,2,2,2,2,3,2,3,2,3,3.$$

Can one bound the visits to the losing region if all three remainders move at different speeds?

## Further reading

[The probability of the Alabama paradox](https://arxiv.org/abs/1104.2137) studies losses under the largest-remainder method. This question optimizes over integer populations with a prescribed total.

[Lean statements and supporting proofs](../Houses/Losses.lean) · [Reproduce the experiments](../experiments/houses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
