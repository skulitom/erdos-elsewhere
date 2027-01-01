# Randomizing the environment

**EE-368 · Random environments**

> **Start with one root. A schedule has m generations of type 2 and m of type 3 in any order. In type k each current vertex independently has k children with probability 1/k and none otherwise. Choose a schedule uniformly from all such orders. For a fixed schedule let R be the reciprocal probability of a nonempty final level. Does the variance of R over schedules converge to a strictly positive finite limit as m tends to infinity?**

## Two sources of randomness

Once the order is fixed, survival is a probability obtained by composing [two scalar maps](branch-correction.md). The variable here is its reciprocal as the **schedule** varies. For $m=1$ there are just two values, $18/5$ and $24/7$. Their average is $123/35$, so the variance is $9/1225$.

## Why a finite limit might remain

The leading increments in reciprocal survival are $1/2$ and 1. Their sum is fixed by the counts. The next increments are roughly inversely proportional to the number of backward steps already taken. Their absolute sum can grow logarithmically, but the sum of squared weights is bounded. This suggests a finite variance if the dependence between the increments is controlled.

The experiment enumerates all $\binom{20}{10}=184756$ balanced orders at the largest reported size. It computes the mean first and then sums squared deviations to reduce cancellation.

## Further reading

[A unifying approach to branching processes in varying environments](https://arxiv.org/abs/1703.01960) studies survival and extinction for time-dependent offspring laws.

[Lean statements and supporting proofs](../Generations/Shuffle.lean) · [Reproduce the experiments](../experiments/generations.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
