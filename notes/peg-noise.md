# Noise at the central cut

**EE-464 · Probability on networks**

> **From one top bin drop t balls through n rows of pegs. A ball at bin j goes to j or j+1 on the next row. Each peg alternates between those directions, with independent fair first directions. Take t independently uniform on 0,…,2ⁿ−1. Subtract the fair-turn expectation conditional on t from the number landing in bins 0 through ⌊(n−1)/2⌋. Does the mean square of this error divided by √n tend to a finite positive limit?**

## A noise source only when the load is odd

At an averaging step the rounding error is zero for even load. Otherwise the new peg produces an independent sign times $1/2$, conditional on its input. Thus errors from distinct pegs are orthogonal. The downstream weight from one peg to a fixed cut is a binomial probability.

Summing the **squares** of all possible weights $k$ rows upstream gives $\binom{2k}{k}/4^k$. If we omit pegs outside the board this is still an upper bound. Multiplication by $1/4$ and summation over $k<n$ yields an upper bound of order $\sqrt n$ for the mean square.

## The missing factor

The actual variance contribution from each peg contains its probability of receiving an odd load. The central ones matter most and their loads share a long ancestry. The proposed positive limit asks how these parity probabilities average with the squared weights.

## Further reading

[Deterministic Random Walks on the Integers](https://arxiv.org/abs/math/0602300) studies discrepancy for rotors on the line. Here the levels use fresh pegs, with a single source at the top.

[Lean statements and supporting proofs](../Pegs/Noise.lean) · [Reproduce the experiments](../experiments/pegs.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
