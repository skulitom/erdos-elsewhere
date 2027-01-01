# When two fitted lines disagree

**EE-244 · Least squares and robust regression**

> **Take n up-steps and n down-steps in any order, recording height at times 0 through 2n. A slope is the change of height divided by elapsed time between two different observations. If the lower median of all pairwise slopes is positive, must the least-squares slope with an intercept be at least −1/6 for every n ≥ 1?**

## The long middle

Let U mean one up-step and D one down-step. Use

$$\mathrm U^{232}\big((\mathrm U\mathrm D)^{15}\mathrm U\big)^{30}\mathrm D^{400}\mathrm U^{138}.$$

There are 850 steps in each direction. The middle block spends 930 steps gaining only 30 units. Most pairs well separated inside that block suggest an upward trend.

## Weights change the answer

For heights $h_i$, the least-squares slope is $S/V$ where

$$S=\sum_{i=0}^{2n}(i-n)h_i,\qquad V=\sum_{i=0}^{2n}(i-n)^2.$$

Here $S=-51\,552\,000$ and $V=410\,139\,450$. The slope is about $-0.125694$. To see the role of individual steps, an increment at time $k$ contributes its sign times $\sum_{i=k}^{2n}(i-n)=k(2n+1-k)/2$ to $S$. A long fall away from the endpoints receives a substantial weight. The experiment constructs the word and computes both statistics directly.

## Further reading

[robslopes, Efficient Computation of the (Repeated) Median Slope](https://journal.r-project.org/articles/RJ-2023-012/) explains pairwise and repeated median regression estimators.

[Lean statements and supporting proofs](../Trends/Fit.lean) · [Reproduce the experiments](../experiments/trends.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
