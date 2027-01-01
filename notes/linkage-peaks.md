# Three humps and beyond

**EE-382 · Topology of configuration spaces**

> **Use n ≥ 5 labeled bars of positive integer lengths with odd total, marking one longest bar shorter than all others combined. Let a_j count sets of j other bars whose lengths together with the marked bar total less than half the perimeter. Write b_j = a_j + a_(n−3−j) for 0 ≤ j ≤ n−3. Can the sequence b have arbitrarily many strict interior local maxima?**

## A nine-bar example

Mark the bar of length 26. The perimeter is 65, so the remaining selection may have total length at most six. The bar of length 15 never appears. Seven singletons work. The only admissible pairs consist of two of the four 2s, giving six pairs. Three 2s give four triples. Thus

$$ a=(1,7,6,4,0,0,0). $$

Adding the reversal of $a$ gives peaks at indices 1, 3 and 5. The middle peak appears because the four triples contribute twice at the same index.

## Larger sizes

Lengths $2,2,2,3,8,8,8,9,9,14,30$ give $b=(1,10,39,37,42,37,39,10,1)$. Again there are three strict peaks. The task is to make new peaks survive both the subset-size counts and their reflection in the [polygon formula](linkage-budget.md).

## Further reading

[Farber and Schütz, Homology of planar polygon spaces](https://arxiv.org/abs/math/0609140) gives the short-set formula in Theorem 1.

[Lean statements and supporting proofs](../Linkages/Peaks.lean) · [Reproduce the experiments](../experiments/linkages.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
