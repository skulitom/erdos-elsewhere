# How many slopes can look steep?

**EE-241 · Robust regression**

> **Take n up-steps and n down-steps in any order, recording height at times 0 through 2n. A slope is the change of height divided by elapsed time between two different observations. For each rational threshold q from 1/3 to 1, does placing all the up-steps together between two runs of down-steps of lengths differing by at most one maximize the number of slopes at least q?**

## Tilt the observations

Subtract $qt$ from the height at time $t$. A pair now qualifies exactly when its second tilted height is at least its first. At $q=1/3$, multiplying by three turns each step into either $+2$ or $-4$. The count includes ties.

With $n=4$, the centered climb DDUUUUDD has 19 qualifying pairs among 36. The lower median of its slopes is $1/3$. The threshold formulation keeps the rank information without choosing an interpolation convention.

## Why stop at one third?

At $n=7$, compare DDDUUUUUUUDDDD with DDDUUUUDUUUDDD. For strictly positive slopes their counts are 72 and 73. Positivity here is equivalent to reaching $1/14$, since a positive rise is at least one unit. Above the proposed cutoff a window with $u$ up-steps can contain at most $u/2$ down-steps, a restriction that may make splitting costly.

## Further reading

[robslopes, Efficient Computation of the (Repeated) Median Slope](https://journal.r-project.org/articles/RJ-2023-012/) explains pairwise and repeated median regression estimators.

[Lean statements and supporting proofs](../Trends/Threshold.lean) · [Reproduce the experiments](../experiments/trends.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
