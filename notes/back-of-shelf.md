# Requests from the back

**EE-135 · Random matchings**

> **Uniformly shuffle two copies of each of n book titles. Repeat this list, moving every requested book to the front of a shelf. Let Z count requests in one steady-state period that take the very last book. Does Var(Z)/√n tend to a finite strictly positive limit?**

## A first moment

Read a cyclic word of length $2n$ with each title appearing twice. The shelf is in order of most recent use. If $r$ distinct other books intervene between two requests for the same book, the second request finds it in position $r+1$, counting from one. Lean records this position at the **start** of the gap. This convention shifts which occurrence gets the number and preserves the histogram.

A request at a specified dot takes the last book if the gap **after** that dot contains no complete pair. This is equivalent to the preceding gap meeting every other title. The number $j$ of intervening positions before its mate is uniform on $0,\ldots,2n-2$. Write $N=n-1$. Conditioned on $j\le N$, with $j$ fixed, the chance of no complete pair in those $j$ positions is $2^j\binom Nj/\binom{2N}j$. It vanishes for $j>N$. Therefore

$$ \mathbb E Z=\frac{2n}{2n-1}\sum_{j=0}^N
  \frac{2^j\binom Nj}{\binom{2N}j}=\frac{4^n}{\binom{2n}n}. $$

For the simplification put $k=N-j$ and use $\sum_{k=0}^N 2^{-k}\binom{N+k}k=2^N$. Divide the identity by $2^{N+1}$ to see the chance of getting $N+1$ heads before $N+1$ tails with a fair coin.

## A second moment

Two specified gaps that avoid complete pairs may overlap or share a book. Their joint probability cannot be found by multiplying the two one-gap expressions. The script computes the variance over all small pairings, giving each labeling pattern equal weight because every pattern has $n!$ labelings. It also samples longer lists. Lean uses the finite average of squared deviations over labeled words.

## Further reading

[Predicting Whole-Program Locality through Reuse Distance Analysis](https://www.cs.rochester.edu/~cding/Documents/Publications/pldi03.pdf) uses the number of distinct intervening items as a measure of locality.

[Lean statements and supporting proofs](../Shelves/Variance.lean) · [Reproduce the experiments](../experiments/shelves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
