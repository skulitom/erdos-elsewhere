# Rooks behind glass

**EE-028 · Discrete tomography**

> **Place n rooks on an n by n board, one in each row and column. Record the number of rooks on every diagonal in both directions, keeping the diagonals labeled. Let M(n) be the largest number of placements with identical records. Does (M(n)/n!)^(1/n) converge? Is 16^n M(n) ≥ n! for all sufficiently large n?**

## A record with twelve answers

Number rows and columns from zero. In row order, `2 3 8 7 4 1 0 5 6` and `2 5 8 1 4 7 0 3 6` have the same two sorted lists of diagonal indices. There are ten more answers for those lists. Grouping all $9!$ permutations by these lists gives 335,435 groups.

## How much can a shadow say?

Each half of the record is a multiset of $n$ indices drawn from $2n-1$ possibilities. Even allowing one extra index gives at most $\binom{3n-1}{n}$ choices. Thus

$$
n!\le M(n)\binom{3n-1}{n}^2\le M(n)\,64^n.
$$

Lean checks the counting inequality with the extra index and the power-of-two bound. For a sharper estimate, keep just term $n$ in $(1+1/2)^{3n}$. This gives $\binom{3n}{n}\le(27/4)^n$, so the lower limit of the rate is at least $16/729$.

There is also an exponential cost. At most $n$ positive-slope or negative-slope diagonals of a given family occur in one record. The $n$ longest contain $n^2-\lfloor n^2/4\rfloor$ squares. For large $n$, at least $\lfloor n/10\rfloor$ rows therefore have at most $7n/8$ allowed columns. Otherwise over $9n/10$ rows alone would contribute more than $63n^2/80$ allowed cells. Reveal these short rows first in a random permutation. At each step at least $9n/10$ columns remain, so the conditional chance of staying in the record is at most $35/36$. This bounds the upper limit by $(35/36)^{1/10}$.

Even knowing both marginal histograms separately misses one constraint. For every rook, the squares of its sum and difference indices add to twice the sum of its squared coordinates. Thus the **combined second moment** of the two histograms is fixed before the board is chosen.

## Further reading

[On the X-rays of permutations](https://arxiv.org/abs/math/0506334) studies multiplicities for one diagonal family. Here a record contains both families.

[Lean statements and supporting proofs](../Shadows/Rooks.lean) · [Reproduce the experiments](../experiments/shadows.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
