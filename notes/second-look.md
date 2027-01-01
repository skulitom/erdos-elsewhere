# The price of a second look

**EE-098 · Optimal stopping and random walks**

> **Shuffle n rises of one and n falls of one uniformly, starting at zero. Choose a first interior time in advance. Seeing only its height, either take it or wait for a single later interior observation and take the larger of that height and zero. Let F be the best expected payoff if both times are fixed in advance and A the best if the second time can depend on the first height. Is 60A ≥ 61F for every n ≥ 4?**

Put the observer from [EE-079](median-window.md) on the walk from [EE-032](bridge-snapshots.md). There is no recall. Once the observer waits, the first height is lost. Even the fixed schedule allows the decision to stop to depend on that first height.

## An extra point across seventy walks

Take $n=4$ and first look at time 2. The entries below sum the payoffs over all continuations of **one** prefix. The last five columns give the totals for waiting until the indicated time.

| Height | Prefixes | Stop | 3 | 4 | 5 | 6 | 7 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| −2 | 1 | −30 | 0 | 0 | 3 | 2 | **5** |
| 0 | 2 | 0 | 10 | 8 | **12** | 8 | 10 |
| 2 | 1 | **30** | 25 | 20 | 18 | 12 | 10 |

The best total is $5+2\cdot12+30=59$. One must pick a different return time for each of the two lower rows of heights. When times are fixed, a best policy first looks at time 3 and returns at 7 if the height is negative. Its total is 58. At $n=2,3$ there is no advantage.

## Interchange a sum and a maximum

Write $N=2n$ and let $W(k,x)$ count walks of $k$ steps ending at $x$. This is $\binom{k}{(k+x)/2}$ when possible and zero otherwise. For first time $t$, height $h$ and second time $u$, put

$$
B(t,h,u)=\max\left\{hW(N-t,-h),\
 \sum_{x>0} x W(u-t,x-h)W(N-u,-x)\right\}.
$$

At a fixed $t$, the adaptive total is $\sum_h W(t,h)\max_u B(t,h,u)$. The fixed total is $\max_u\sum_h W(t,h) B(t,h,u)$. In each case maximize over $t$ and divide by $\binom{2n}{n}$.

Lean sums payoffs directly over walks. It asks for an adaptive response to every fixed policy. The state and action sets on reachable histories are finite, so this is equivalent to comparing the two optima. The experiment checks the counting formula against direct enumeration at small sizes.

## Further reading

[On a Simple Optimal Stopping Problem](https://sites.math.rutgers.edu/~zeilberg/EM13/boyce1973.pdf) analyzes stopping when positive and negative balls are drawn without replacement. Our observer must leave the intervening draws unseen.

[Lean statements and supporting proofs](../Reunion/Look.lean) · [Reproduce the experiments](../experiments/reunion.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
