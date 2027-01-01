# A rare short band on a fixed surface

**EE-267 · Random surfaces**

> **Match the 2n labeled sides of a polygon in pairs, gluing paired sides in opposite directions to form an orientable surface. A pair's span is the smaller cyclic distance between its two labels. Fix g ≥ 1. In a uniform genus-g matching with every span at least two, let μ(n,g) be the mean number of pairs of span exactly two. Does n times (n²μ(n,g)/(12g(3g−2)) − 1) tend to −6(g−1) as n grows?**

## Mark one short pair

At $n=4$ the ten genus-one matchings with no adjacent pairs have eight occurrences of span two in total. Thus $\mu=4/5$. Weighting a diagram once for each such pair lets us choose one of the $2n$ possible positions for the short arc when $n\ge3$.

The endpoint between the two marked ends belongs to a chord crossing the marked chord. Removing these two chords removes one handle. The remaining vertices are split into two linear runs by the four removed endpoints. Adjacencies within either run must still be forbidden.

## Counting by exclusion

Let $H(n,g)$ count unrestricted matchings of genus $g$, computed in the script by the Harer–Zagier recurrence. Excluding adjacent pairs on the cycle gives the proposed denominator

$$\sum_{t=0}^n(-1)^t\frac{2n}{2n-t}\binom{2n-t}{t}H(n-t,g).$$

For the marked numerator sum over the two run lengths. With $t$ forced adjacent pairs, the two runs together contribute $(t+1)\binom{2n-3-t}{t+1}$ placements including the choice of split. Multiply this by $2n(-1)^tH(n-2-t,g-1)$ and sum. Large cancellations make exact integer arithmetic useful.

## Further reading

[Simple recurrence formulas to count maps on orientable surfaces](https://arxiv.org/abs/1402.6300) discusses recurrences including the one-face case.

[The genus of a random chord diagram is asymptotically normal](https://arxiv.org/abs/1108.5214) treats the genus distribution for unrestricted matchings.

[Lean statements and supporting proofs](../Handles/Thin.lean) · [Reproduce the experiments](../experiments/handles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
