# Quiet at both ends

**EE-119 · Fourth moments**

> **Are there arbitrarily long words of signs such that for every prefix and every suffix of length m ≥ 1, the mean fourth power of the magnitude of its sign polynomial on the unit circle is at most 3m²/2?**

## An integer test for an integral

Take a word $a_0,\ldots,a_{m-1}$ and let $P(z)=\sum_j a_j z^j$. The coefficient at frequency $t>0$ in $|P|^2$ is $C_t=\sum_{j=0}^{m-1-t}a_j a_{j+t}$. The constant term is $m$ and the negative frequencies mirror the positive ones. Taking the mean of $|P|^4$ gives

$$ E=m^2+2\sum_{t=1}^{m-1}C_t^2. $$

The test is simply $2E\le 3m^2$. At length two every word has $E=6$, so the constant cannot decrease. At length three the first and last signs must be opposite.

## Growing a word

The word `++-+----+` passes from both ends. The experiment starts with `++`, using global negation and multiplication by alternating signs to normalize the first two entries. Both operations preserve $E$ on every subword. It retains all words passing the prefix tests and then inspects suffixes **without using suffix failure to prune**. A failed suffix can disappear after an extension.

Lean uses the integer expression for the mean, proves the constant term bound and checks the short example using exact arithmetic.

## Further reading

[Crosscorrelation of Rudin-Shapiro-Like Polynomials](https://arxiv.org/abs/1702.07697) discusses fourth norms and correlation sums for recursive constructions.

[Lean statements and supporting proofs](../Keys/Fourth.lean) · [Reproduce the experiments](../experiments/keys.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
