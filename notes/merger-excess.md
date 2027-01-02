# Discard the first few arrivals

**EE-478 · Stochastic orders**

> **Each of m labels independently chooses one of a boxes uniformly. Each box then independently chooses one of b bins uniformly, carrying all its labels together. All choices are independent. From each nonempty bin discard up to r labels, then count unordered triples left together in that bin. For every m ≥ 1, 2 ≤ a < b and integer r ≥ 0, is the expected total at least as large as when b comes first?**

## A family of tests

If the bin loads are $N_i$, the score is $\sum_i\binom{(N_i-r)_+}{3}$. At $r=0$ the orders tie because the probability that a specified triple ends together is symmetric in the two intermediate sizes. At $r=m-3$ for $m\ge 3$ the score detects complete merger.

## Computing without partitions

In a specified final bin the number $J$ of boxes routed there is binomial with parameters $a,1/b$. Conditional on $J$, the number of labels arriving has the binomial law with parameters $m,J/a$. Multiply the one-bin expectation by $b$. This mixture lets the script test all the cutoffs without constructing individual random functions.

The zero-cutoff tie makes a pointwise comparison of all the nonempty load frequencies too much to hope for. The question is about the sums against these particular shifted polynomials.

## Further reading

[Local limit theorems for finite and infinite urn models](https://arxiv.org/abs/math/0604397) studies distributions of occupancy counts. Here an intermediate allocation forces some labels to travel together.

[Lean statements and supporting proofs](../Mergers/Excess.lean) · [Reproduce the experiments](../experiments/mergers.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
