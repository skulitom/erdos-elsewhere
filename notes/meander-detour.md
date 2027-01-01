# The price of keeping one loop

**EE-124 · Reconfiguration**

> **Fix a noncrossing top matching A on 2n dots. Each of the noncrossing bottom matchings B and C forms one loop with A. Can B be changed into C in at most n−ℓ pairs of flips, where ℓ counts loops of B with C, keeping the bottom noncrossing throughout and one loop with A after each pair? A flip reconnects two bottom arches.**

## Why count flips in pairs?

A noncrossing perfect matching pairs each even dot to an odd one. A planar flip interchanges two of the odd partners. Relative to any fixed drawing, this transposition splits one cycle of the alternating walk or merges two cycles. Starting at $B$ and comparing to $C$, the loop count must rise from $\ell$ to $n$. Thus at least $n-\ell$ individual flips are needed.

Comparing to $A$ instead, the endpoints both have one loop. The number of flips is even. One cannot demand connectivity immediately after the first flip.

## An unavoidable detour

Read each parenthesis pair as an arch. Consider

| Role | Matching |
| --- | --- |
| Fixed top $A$ | `()()(((())))` |
| Start $B$ | `(((((())))))` |
| Finish $C$ | `(((())))(())` |

The start and finish form two loops together, giving a lower bound of four flips. Breadth-first search gives four without the intermediate condition and six with it.

To reproduce this, group bottom drawings by the $n-2$ arches left untouched by a flip. Join any two distinct completions of the same partial drawing. For a fixed top, retain its one-loop partners and join them if they have a common neighbor in the flip graph. One step in this smaller graph costs exactly two flips.

Lean counts a change of four partners as a flip between legal matchings. This is equivalent to removing two arches and reconnecting their endpoints.

## Further reading

[Asymptotics for a Class of Meandric Systems, via the Hasse Diagram of NC(n)](https://arxiv.org/abs/1708.05188) connects the loop statistic to a distance in the lattice of noncrossing partitions.

[Lean statements and supporting proofs](../Meanders/Surgery.lean) · [Reproduce the experiments](../experiments/meanders.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
