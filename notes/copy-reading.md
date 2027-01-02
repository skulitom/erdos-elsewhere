# Reading the ring through a single counter

**EE-560 · Inverse problems for Markov chains**

> **On an n-site binary ring, each step picks a fresh uniform site to copy its left neighbor. Given the initial number of ones and the exact joint distribution of the numbers of ones after steps 1 through t, is the least t sufficient to identify every initial word up to rotation equal to floor(2n/3)−1 for every n ≥ 6?**

## Two steps leave a tie

The starts `001011` and `001101` both have three ones. They give identical laws through two steps. For the history $4,3,3$ the counts are ten and eight out of $6^3$ site lists. The experiment concerns access to the whole joint law. One sample history may remain compatible with many starts.

## How to compare large tables exactly

Assign a variable $z_{j,k}$ to observing $k$ ones at time $j$. Every update list gives a monomial, the product of its observation variables. The sum over lists has the history counts as coefficients. Different values at even **one** integer substitution certify different distributions. Backward recursion evaluates these polynomials without listing all histories. The seed chooses substitutions, while the separation test itself is exact.

Equal evaluations alone prove nothing about equality of laws. For each lower-bound witness, propagate the signed difference of the two starting point masses. Split at every step by the observed number of ones. Every prefix must have signed mass zero, and identical signed states can be reused.

At twelve sites the pair `000010001001` and `000010010001` survives six steps. Seven suffice for all rotation classes. What forces the gain of two observations every three sites?

## Further reading

[Coalescing random walks and the voter model](https://www.stat.berkeley.edu/~aldous/RWG/Book_Ralph/Ch14.S3.html) gives background on the voter model. Here all copies are from the left and the unknown is the original arrangement.

[Lean statements and supporting proofs](../Copying/Reading.lean) · [Reproduce the experiments](../experiments/copying.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
