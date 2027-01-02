# Do efficient roads all look alike?

**EE-434 · Asymptotic rigidity**

> **Begin with the single gap 1. At each step split any gap into two positive parts in place. At n gaps gᵢ write Aₙ = n∑gᵢ² and C = 1/(2 log²2), with natural logarithms. Suppose Aₙ tends to C. For every x between 1/(2 log 2) and 1/log 2, must the fraction of gaps with ngᵢ ≥ x tend to 1/(x log 2)−1?**

## Two snapshots

The triples $(1,4,4)/9$ and $(2,2,5)/9$ have the same sum and the same sum of squares. The first has two gaps at least as long as the mean. The second has just one.

## A whole sequence

For the [logarithmic schedule](stop-slack.md) the scaled gaps look like $1/(u\log 2)$ with $u$ ranging uniformly from 1 to 2. Solving the threshold inequality gives the stated tail formula. It runs from one to zero on exactly the interval of thresholds in the question.

The essential hypothesis is cost convergence at **every** large size. A long gap that remains unsplit for many steps contributes a growing fraction of that cost. The gap distribution and the ages of its members may have to be studied together.

## Further reading

[Inserting Points Uniformly at Every Instance](https://www.jaist.ac.jp/~t-asano/papers/teramoto.pdf) considers sequential insertion on an interval.

[Greedy vector quantization](https://arxiv.org/abs/1409.0732) studies the error of growing finite codebooks.

[Lean statements and supporting proofs](../Stops/Profile.lean) · [Reproduce the experiments](../experiments/stops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
