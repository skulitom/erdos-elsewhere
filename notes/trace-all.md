# More collisions than counting predicts?

**EE-459 · Information theory**

> **For a binary word v of length n let B(v) count ordered pairs of subsets of positions that spell identical subsequences, including empty subsets and allowing equal choices. Is there a constant c > 3/2+√2 such that every sufficiently long word satisfies B(v) ≥ cⁿ?**

## An unattainable ideal?

If the $\binom nk$ copies at length $k$ were perfectly shared among the $2^k$ possible outputs, their squared multiplicities would sum to $\binom nk^2/2^k$. Cauchy–Schwarz gives

$$ B(v)\ge\sum_{k=0}^n\binom nk^2/2^k
\ge \frac{(1+1/\sqrt2)^{2n}}{n+1}. $$

The exponential base is $3/2+\sqrt2$. The question asks for a strict improvement that holds for all inputs.

## A two-prefix recursion

Let $D(i,j)$ count pairs of subsequences from prefixes of lengths $i,j$ of the same word. Include pairs omitting either final position and subtract the overlap. If the two final symbols agree, one can also append both to any earlier pair. Thus $D(i,j)$ equals $D(i-1,j)+D(i,j-1)$ minus $D(i-1,j-1)$ only when those symbols differ. The experiment cross-checks this against a calculation by output length.

## Further reading

[The Input and Output Entropies of the k-Deletion/Insertion Channel](https://arxiv.org/abs/2202.03024) studies conditional entropies of deletion and insertion channels. The collision counts here use multiplicities of surviving words.

[Lean statements and supporting proofs](../Traces/Rate.lean) · [Reproduce the experiments](../experiments/traces.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
