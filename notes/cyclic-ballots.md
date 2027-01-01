# A little more likely to cycle

**EE-096 · Social choice and order theory**

> **Three voters independently draw uniform linear extensions of the same finite partial order. Fix three pairwise incomparable items. Is the probability of a strict majority cycle on these three items at most 1/16?**

[EE-015](ranks.md) compares ballots to a collective ranking. In [EE-060](parallel-comparisons.md) we sampled a ranking from a partially ordered set. This time every voter respects the same list of constraints. A cycle means that the majority prefers $A$ to $B$, $B$ to $C$ and $C$ to $A$, or the reverse.

## Only two products matter

Write $p_{ABC}$ for the probability of seeing $A,B,C$ in this order, ignoring all other items. The probability in question is

$$ 6(p_{ABC}p_{BCA}p_{CAB} + p_{ACB}p_{CBA}p_{BAC}). $$

Indeed, a ballot agrees with at most two edges of a proposed cycle. The voters together need at least six agreements. So each voter must agree twice and each edge must lose exactly one vote. This forces one ballot of each of the three cyclic rotations, in any voter order.

If the first three probabilities sum to $s$, the arithmetic–geometric mean inequality bounds the display by $2(s^3+(1-s)^3)/9$. For unrestricted ballot laws the upper bound $2/9$ is attained by making just the three rotations equally likely. Giving all six rankings equal weight yields $1/18$.

## Nine items

Index three families $A_i,U_i,V_i$ by $i$ modulo three. Impose only the following inequalities and their transitive consequences.

$$ U_i < A_i,\qquad U_i < V_i,\qquad A_{i+1}<V_i. $$

List the $A$ indices in the order in which they appear. Recursively removing a minimal item gives these counts among the 1,431 linear extensions.

| Relative order | 012 | 120 | 201 | 021 | 210 | 102 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Count | 234 | 234 | 234 | 243 | 243 | 243 |

Thus the probability is $6(234^3+243^3)/1431^3=1/18+1/16854$. The tiny gain has a simple explanation. When cyclic rotations have equal masses within each orientation, the excess over $1/18$ is exactly $(2s-1)^2/6$.

Lean labels the three distinguished items 0, 1, 2 and clears the denominator in the counting formula. The supporting proofs check the arithmetic of the example. The experiment independently tallies extensions and tests the formula against all ordered triples of relative rankings.

## Further reading

[An Analysis of Random Elections with Large Numbers of Voters](https://homepages.math.uic.edu/~mht/papers/elections.pdf) studies cycles with many voters under impartial culture. Here the electorate has size three and the common constraints can skew their rankings.

[Lean statements and supporting proofs](../Reunion/Cycle.lean) · [Reproduce the experiments](../experiments/reunion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
