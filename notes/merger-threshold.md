# An observer who hears only a number

**EE-480 · Asymptotic probability**

> **Each of m labels independently chooses one of a boxes uniformly. Each box then independently chooses one of b bins uniformly, carrying all its labels together. All choices are independent. Compare (a,b) = (n,2n) and (2n,n), observing only the number of occupied final bins. As n grows and m ≥ 1 varies, does the total variation distance of the two count laws tend to zero if m⁶/n⁵ tends to zero and to one if m⁶/n⁵ tends to infinity?**

## Why an exponent of five sixths?

Use inclusion–exclusion to count the number of distinct occupied bins. The terms involving sets of up to three labels match exactly. For $m$ small compared with $n$, the first unmatched term has magnitude

$$\binom m4 \frac{(n-1)(2n-1)n}{n^3(2n)^3},$$

suggesting a mean shift of order $m^4/n^3$. Fluctuations in the number of pairs suggest a standard deviation on the scale $m/\sqrt n$. The square of the ratio of the two scales is $m^6/n^5$.

## Two different statistics

For [EE-479](merger-quartets.md) even the presence of a group of four is visible. A count alone cannot distinguish a group of four from three disjoint pairs if all remaining groups are singletons and the population is fixed. The Lean statement uses the event characterization of total variation. It puts no restriction on the critical window or on the rates at which the ratios approach zero or infinity.

## Further reading

[Local limit theorems for finite and infinite urn models](https://arxiv.org/abs/math/0604397) studies distributions of occupancy counts. Here an intermediate allocation forces some labels to travel together.

[Lean statements and supporting proofs](../Mergers/Threshold.lean) · [Reproduce the experiments](../experiments/mergers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
