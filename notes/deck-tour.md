# A single tour through the deck

**EE-235 · Probability on permutations**

> **Interleave A = (n+1,…,2n) and B = (1,…,n) in order, keeping the number of A cards at least that of B cards in every prefix. Regard the deck as a permutation from positions to labels. With all legal interleavings equally likely, does n times the probability of a single cycle tend to 2?**

## Two different conditioning events

First ignore the lead constraint and take a uniformly random balanced word. Any word starting with B or ending with A has a fixed point. Avoiding both has probability

$$\frac{n}{2n}\frac{n}{2n-1}.$$

Every full tour in a deck of size at least two survives this test, so just conditioning on the endpoints boosts its probability by a factor tending to four.

## A guess for the constant

A uniform random permutation of $2n$ labels makes a full tour with probability $1/(2n)$, by counting circular arrangements. Using this as a heuristic for balanced shuffles and multiplying by four gives $2/n$. The gamble is that the remaining prefix inequalities have little additional effect on this scale. They are far from automatic. Among the $\binom{2n}n$ words only a fraction $1/(n+1)$ stay above the floor, by reflecting the prefix up to the first violation.

The script reports exact counts first and independent random trials separately. In the latter, rotate a word with one extra B just after the first global minimum of its running lead, then drop the final B. Each legal word has exactly $2n+1$ preimages, the rotations of its one-step extension.

## Further reading

[Applications of Symmetric Functions to Cycle and Subsequence Structure after Shuffles](https://arxiv.org/abs/math/0102176) develops cycle counts for related shuffling models.

[The combinatorics of biased riffle shuffles](https://arxiv.org/abs/math/9712240) treats a probabilistic riffle model with biased choices.

[Lean statements and supporting proofs](../Riffles/Orbit.lean) · [Reproduce the experiments](../experiments/riffles.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
