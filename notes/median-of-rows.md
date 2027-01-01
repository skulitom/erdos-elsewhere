# A trend that approaches full speed

**EE-242 · Repeated medians**

> **Take n up-steps and n down-steps in any order, recording height at times 0 through 2n. A slope is the change of height divided by elapsed time between two different observations. At each observation take the lower median of its 2n incident slopes, then the median of the resulting 2n+1 values. For n ≥ 2, is the maximum exactly (k−1)/(k+1), where k = ⌈n/2⌉?**

## The choice inside a row matters

A row of $2n$ slopes has lower median above $q$ exactly when more than $n$ entries exceed $q$. The median of the row medians then exceeds $q$ exactly when at least $n+1$ rows pass that test. This lets the Lean formulation avoid sorting fractions.

On DDUUUUUDDD, the row medians in time order are

$$0,\ \tfrac14,\ \tfrac23,\ \tfrac35,\ \tfrac12,\ \tfrac12,\ \tfrac35,\ \tfrac23,\ \tfrac14,\ 0,\ -\tfrac15.$$

The repeated value is $1/2$. Pooling all pairs first as in [EE-241](steepest-window.md) gives a lower median of $1/3$.

## Rows as vertices

Join two observation times when their slope exceeds the threshold. To beat the proposed answer the resulting graph needs a majority of vertices with degree strictly above half the other vertices. In a segment with $u$ up-steps and $d$ down-steps, the threshold condition is simply $u>kd$.

## Further reading

[robslopes, Efficient Computation of the (Repeated) Median Slope](https://journal.r-project.org/articles/RJ-2023-012/) explains pairwise and repeated median regression estimators.

[Lean statements and supporting proofs](../Trends/Repeated.lean) · [Reproduce the experiments](../experiments/trends.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
