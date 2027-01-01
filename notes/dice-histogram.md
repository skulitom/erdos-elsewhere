# Is the center always most crowded?

**EE-270 · Enumerative probability**

> **Deal labels 1 through 3n to three fair n-sided dice A, B, C with consecutive labels always on different dice. Call a deal balanced if the numbers of winning face pairs for A over B, B over C and C over A are all equal to a common W. Higher label wins. If c(n,k) counts balanced deals with W = k, is c(n,k+1) ≤ c(n,k) whenever 2k ≥ n², for every n ≥ 3?**

## The far tail

At eleven faces the upper half of the row is

| Wins | 61 | 62 | 63 | 64 |
| --- | ---: | ---: | ---: | ---: |
| Deals | 295653 | 20844 | 174 | 6 |

The drop slows near the edge. Indeed $174^2<20844\cdot6$. Reflection of the word reverses every contest, taking $k$ to $n^2-k$, and preserves the consecutive-label rule. A positive answer would imply there are no internal gaps in the score set.

## A possible injection

Exchanging one adjacent pair of distinct letters moves just one of the three win counts by a unit and may create a repeated neighbor. Getting from $k+1$ to $k$ requires a coordinated change in all three contests. A useful first test is whether three disjoint adjacent exchanges can do this on the outermost nonempty level.

## Further reading

[Possible probability and irreducibility of balanced non-transitive dice](https://arxiv.org/abs/2006.12866) investigates possible winning probabilities for balanced triples.

[Lean statements and supporting proofs](../Deals/Profile.lean) · [Reproduce the experiments](../experiments/deals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
