# A calendar for the peak

**EE-033 · Excursion theory**

> **A uniformly shuffled walk has n up-steps and n down-steps. Of the times 0 through 2n−1 you must miss exactly m, chosen in advance. You win if you observe a global maximum at least once. Is the following rule optimal? Miss ⌊m/2⌋ even times and the rest odd. Within each parity with k misses, miss indices ⌊in/k⌋ for i = 0,…,k−1, numbering its n times from zero.**

## Alternate the pairs

At $n=4$ with four observations, watching every other step loses whenever the peak has the wrong parity. Watching two, skipping two and repeating wins on 48 of the 70 walks. Start and finish coincide, so time $2n$ duplicates time zero and is omitted.

## A smaller search space

All peak times have the same parity. Fix a nonempty set of exact peak times in that parity. If the circular gaps in parity indices are $g_1,\ldots,g_s$, the number of walks with **exactly** these peaks is

$$
\prod_j C_{g_j-1},\qquad C_k=\binom{2k}{k}/(k+1).
$$

Between consecutive peaks the walk must start down, stay strictly below the peak and end up. Removing the first and last steps leaves a nonpositive bridge, counted by reflection. Choices concatenate cyclically. Translating the resulting walk to start at zero is unique.

For each set of missed indices, sum these products over all its nonempty subsets. Add the results for the two parities. The experiment computes all subset sums together, then checks the proposed placement and the best split between the parities. It compares the formula with a direct enumeration through $n=7$.

Lean models the actual observations, proves monotonicity of failures and checks that the proposed times are distinct and in range. The excursion count is an informal argument.

## Further reading

[Lengths and heights of random walk excursions](https://www.renyi.hu/~csaki/pdf/csaki-hu.pdf) provides background on the random segments between successive visits to a level.

[Lean statements and supporting proofs](../Bridges/Watch.lean) · [Reproduce the experiments](../experiments/bridges.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
