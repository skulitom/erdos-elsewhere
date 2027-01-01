# Can most starting points suggest a climb?

**EE-243 · Circular time series**

> **Take n up-steps and n down-steps in any order, recording height at times 0 through 2n. A slope is the change of height divided by elapsed time between two different observations. Can a circular step word with n ≥ 1 give a strictly positive lower median of all pairwise slopes at three quarters or more of its 2n cuts? Include both endpoints after each cut and count starting positions with multiplicity.**

## A misleading small table

For DDUUUUDD the positive-pair counts at the eight cuts are

$$23,\ 21,\ 16,\ 10,\ 8,\ 10,\ 16,\ 21.$$

Each count is out of 36, so exactly three cuts pass. At twelve steps UUUUUDDDUDDD gives six successful cuts. The guess that half is an absolute ceiling fails. The word UUUUUUDDDDDUDUUUDDDDDDUUUD gives fourteen successful cuts out of 26. The script includes a longer example found by swapping steps.

## Updating a cut

Keep the heights on the circle fixed, since vertical translations preserve every slope. When the first height $a$ is dropped and the next height $b$ is duplicated at the end, subtract the number of circular observations strictly above $a$ and add the number strictly below $b$. Thus a single histogram permits a linear sweep after the first count.

## Further reading

[robslopes, Efficient Computation of the (Repeated) Median Slope](https://journal.r-project.org/articles/RJ-2023-012/) explains pairwise and repeated median regression estimators.

[Lean statements and supporting proofs](../Trends/Rotations.lean) · [Reproduce the experiments](../experiments/trends.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
