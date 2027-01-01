# The chance of an empty queue

**EE-324 · First passage**

> **Start at workload W = 0. Using a positive integer a updates W to W+a or max(0,W−a) by a fresh fair coin. Use each of 1,…,n once in a fixed order. Does the probability of finishing at zero in increasing order, divided by the maximum probability over all permutations, tend to one as n grows?**

## Read the day backwards

If the signed changes are $x_1,\ldots,x_n$, unwinding the reflection rule gives

$$W_n=\max(0,x_n,x_n+x_{n-1},\ldots,x_n+\cdots+x_1).$$

So an empty finish means all partial sums of the reversed changes are nonpositive. After flipping every sign, count paths with all partial sums nonnegative. The experiment builds the order from the last job backward. If $s$ paths remain after a prefix and $k$ jobs are unused, no continuation can supply more than $2^ks$ successes.

## How much is lost?

| Jobs | Increasing | Best | Ratio |
|---:|---:|---:|---:|
| 6 | 23 | 24 | 0.958 |
| 7 | 42 | 47 | 0.894 |
| 8 | 84 | 87 | 0.966 |
| 9 | 156 | 167 | 0.934 |
| 10 | 301 | 317 | 0.950 |

At six the order $1,4,5,3,2,6$ gains one history out of 64. The oscillations in the table make it risky to guess a rate. [EE-322](closing-delay.md) asks about expected delay instead of the probability of avoiding it.

## Further reading

[Performance of the smallest-variance-first rule in appointment sequencing](https://arxiv.org/abs/1812.01467) compares rules for ordering appointments when service times are uncertain.

[Lean statements and supporting proofs](../Waiting/Empty.lean) · [Reproduce the experiments](../experiments/waiting.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
