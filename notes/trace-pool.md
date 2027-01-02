# Do pooled tables fluctuate less?

**EE-532 · Convex order**

> **Choose uniformly among n by n nonnegative integer tables with all row and column sums t and call the diagonal sum Xₜ. For n ≥ 2 and r,s ≥ 1 take Xᵣ and Xₛ independently. Is the mean of max(Xᵣ+Xₛ−a,0) at most that of max(Xᵣ₊ₛ−a,0) for every integer threshold a ≥ 0?**

## A choice between two experiments

At size two, a uniform table of margin two has trace $0,2,4$ with equal probabilities. Alternatively, add two independent uniform permutation matrices. Their trace sum has the same support with probabilities $1/4,1/2,1/4$. Above threshold two, the expected excesses are $2/3$ and $1/2$ respectively.

There is a reason the two laws differ. Adding smaller tables favors sums that can be split in many ways. That multiplicity need not be constant even within a single trace class.

## Size three

For a single table of margin two the trace counts are

$$3,6,6,2,3,0,1.$$

For ordered pairs of permutation matrices they are

$$4,12,9,4,6,0,1.$$

The mean trace is two in both experiments. At threshold two the single table gives mean excess $12/21$, compared with $20/36$ for the pair.

On a finite integer interval a convex function is an affine function plus a nonnegative combination of the functions $(x-a)_+$. The coefficients are its second differences. This makes the question equivalent to a comparison in convex order. The script checks it without rounding by summing differences of normalized counts twice after clearing the denominators.

## Further reading

[A Markov Basis for Conditional Test of Common Diagonal Effect in Quasi-Independence Model for Square Contingency Tables](https://arxiv.org/abs/0802.2603) studies the classes defined by common margins and diagonal sum. Here two sampling rules give different weights to these classes.

[Lean statements and supporting proofs](../Tablesums/Pool.lean) · [Reproduce the experiments](../experiments/tablesums.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
