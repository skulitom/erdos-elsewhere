# Random bars and a shrinking deficit

**EE-384 · Probabilistic topology**

> **Mark one bar of length 3 and take N ≥ 4 other bars, N even, independently of length 1 or 3 with equal probability. Let B be twice the number of subsets of the other bars which, with the marked bar, total less than half the perimeter. Does N² Var(1−B/2^N) tend to 72/(125π)?**

## A second randomization

The perimeter is odd and the marked bar is among the longest. By the [short-set formula](linkage-budget.md), $B$ is the total Betti number. Fix the lengths for a moment. Give the $N$ unmarked bars independent random signs, and let $D$ be their signed sum. Short sets correspond to $D<-3$, so symmetry and even parity give

$$ 1-B/2^N=\Pr(D\in\{-2,0,2\}\mid\text{lengths}). $$

The variance in the question is over **lengths**, after this conditional probability is calculated.

## Predicting the constant

If a fraction $x$ of the unmarked bars have length three, the variance of $D$ is $N(1+8x)$. A local Gaussian approximation on the even lattice suggests a deficit near $g(x)/\sqrt N$, with $g(x)=6/\sqrt{2\pi(1+8x)}$. The variance of $x$ is $1/(4N)$, so the candidate constant is $g'(1/2)^2/4=72/(125\pi)$. Turning this into a variance limit requires more accuracy than a leading estimate of the mean.

## Further reading

[Farber and Schütz, Homology of planar polygon spaces](https://arxiv.org/abs/math/0609140) gives the short-set formula in Theorem 1.

[Betti numbers of random manifolds](https://arxiv.org/abs/math/0703929) studies averages of topological invariants for random linkages.

[Lean statements and supporting proofs](../Linkages/Random.lean) · [Reproduce the experiments](../experiments/linkages.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
