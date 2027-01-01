# Two isolated spirals

**EE-325 · Knot theory**

> **For a permutation of the heights 0,…,2n, use them in traversal order in a (2n+1)-petal knot diagram. Let C be the coefficient of z² in its Conway polynomial. For n ≥ 2 is C equal to binomial(n+2,4) for the cyclic arithmetic orders of step n or n+1 modulo 2n+1, and at most binomial(n+2,4)−(n−1) for every other order?**

## From a permutation to a knot

A petal diagram has one multiple crossing. The arcs between successive visits form nonnested petals. Give each visit a different height, in traversal order, to specify which strands go over the others. Rotating the list merely changes the starting point. We use the Casson invariant $C$, also written $c_2$. The questions here concern diagrams, so many orders can represent the same knot.

At seven petals the step-three order $0,3,6,2,5,1,4$ gives five. Its reverse also gives five. The next score is three. At nine petals the two highest distinct scores are 15 and 12. At eleven petals the optional `--eleven` search checks all 3,628,800 rooted orders. Just two reach 35, and 22 reach the next value, 31.

## What Lean computes

Here is the combinatorial formula from the reference. Index heights $v$ from zero. For $i\le j\le k\le l$, require $v_i<v_k$ and $v_l<v_j$. Add $(-1)^{i+j+k+l+1}$ if the indices are strictly increasing. Also include these three types with exactly one tie.

| Tie | Parity condition |
|---|---|
| $i=j$ | $i,k$ agree and $l$ differs |
| $j=k$ | All agree |
| $k=l$ | $j,k$ agree and $i$ differs |

Ties encode two crossings on a common strand. The Lean files check this finite formula on height lists. The identification with the topological invariant comes from the cited work.

## Further reading

[Invariants of Random Knots and Links](https://arxiv.org/abs/1411.3308) derives the signed crossing-pair formula for the Casson invariant in the Petaluma model.

[Lean statements and supporting proofs](../Petals/Spiral.lean) · [Reproduce the experiments](../experiments/petals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
