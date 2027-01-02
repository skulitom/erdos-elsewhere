# How much does doubling the die cost?

**EE-524 · Random generation**

> **For m ≥ 2 let E(m) = ∑ₙ₌₀^∞ 2⁻ⁿ ∑ⱼ₌₀ⁿ (C(n,j) mod m), the optimal expected time at a fair coin for an m-face simulator required to work at every bias and pay all faces equally at each stopping time. With q = ⌊log₂m⌋, is q(E(2m)−E(m)−1)² bounded above and greater than 1/16 for infinitely many m?**

## Keep the unused prefixes

At each depth $n$ group unresolved words by their number $j$ of heads. Pay out every complete group of $m$ words in the same class, one to each face. A previously paid group removes a multiple of $m$ descendants from each later class. Thus the remaining counts are exactly the remainders of [EE-523](toss-bias.md) at every depth simultaneously.

For a fair coin each remaining word has probability $2^{-n}$. Summing the probabilities of still waiting gives $E(m)$. The row sum is at most $(n+1)m$, so the series converges. For any fixed bias strictly between zero and one the probability of still waiting also tends to zero, since each word is exponentially unlikely.

## Look at the odd quotients

For an integer $c$ the difference $c\bmod 2m-c\bmod m$ is $m$ if $\lfloor c/m\rfloor$ is odd and zero otherwise. Thus every row contributes a nonnegative amount to the extra cost. At $m=57$ the extra cost is about $0.769$ tosses. At $m=1620$ it is about $1.422$.

After row $N$ the neglected contribution is at most $m(N+3)2^{-N}$. The experiment bounds the squared discrepancy at both endpoints of the resulting interval. Lean expresses the two assertions with sufficiently long finite sums. A positive margin above $1/16$ is required at arbitrarily large scales.

## Further reading

[Interval Algorithm for Random Number Generation: Information Spectrum Approach](https://arxiv.org/abs/1904.09782) discusses simulation rates for general sources. Here an unknown bias imposes a constraint even when evaluating the rule on a fair coin.

[Lean statements and supporting proofs](../Tosses/Double.lean) · [Reproduce the experiments](../experiments/tosses.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
