# The price of a legal detour

**EE-512 · Reconfiguration of quota sequences**

> **In d labeled districts with positive integer populations totaling m, a seat order names one recipient of each of m successive seats. At every prefix of length t a district of size a must have ⌊ta/m⌋ or ⌈ta/m⌉ seats. For d ≥ 2, if two valid orders are k adjacent swaps apart without restrictions, can one always pass between them in at most 2k adjacent swaps while every intermediate order is valid?**

## A pair that cannot take the shortcut

Label the four districts $0,1,2,3$ with populations $1,1,2,3$. Compare

$$2302313 \qquad\text{and}\qquad 2312303.$$

The singletons have traded places across the middle $23$. Each must cross two letters and the other singleton, giving five crossings in total. The first move on a shortest route has to exchange the $0$ with the next $2$ or the $1$ with the preceding $3$. The first move would give district 2 two seats by time three. The second would leave district 3 with only one by time five. Both violate quota.

Number adjacent boundaries from zero. The sequence $3,2,3,4,3,2,3$ works. It turns the intervening $23$ around and restores it at the end. Every swap of different letters reverses the parity of the inversion count, so six cannot suffice.

## A possible sharp family

Take populations $(1,1,2,4r-4)$ for $r\ge2$. Use four blocks of length $r$, writing $D$ for $r-1$ copies of district 3. Compare

$$D0\,D2\,2D\,1D \qquad\text{with}\qquad D1\,D2\,2D\,0D.$$

Each block must contain exactly one letter other than 3. A boundary exchange of those letters needs both right at the boundary. For the first few $r$ the two distances are $4r+1$ and $8r-3$. If this persists, no factor below two works. The script finds unrestricted distances by pairing successive copies of each letter in order and counting inverted pairs. It finds legal distances by walking the graph of valid orders.

## Further reading

[In This Apportionment Lottery, the House Always Wins](https://arxiv.org/abs/2202.11061) concerns monotone apportionment. Here an entire monotone history is a vertex and changing a single intermediate allocation is a move.

[Lean statements and supporting proofs](../Houses/Exchange.lean) · [Reproduce the experiments](../experiments/houses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
