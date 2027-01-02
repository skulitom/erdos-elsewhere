# One stop is closed

**EE-435 · Robust facility location**

> **Begin with the single gap 1. At each step split any gap into two positive parts in place. At n gaps gᵢ write Aₙ = n∑gᵢ² and C = 1/(2 log²2), with natural logarithms. For n ≥ 2 let Bₙ be the worst value of (n−1) times the new sum of squares after merging any adjacent pair. Is 3C the smallest attainable limsup of n(Bₙ−C)?**

## Size and adjacency

Closing the stop between gaps $a$ and $b$ raises the unnormalized sum of squares by $2ab$. With $P_n$ the maximum adjacent product, the exact identity is

$$ n(B_n-C)=n(A_n-C)-A_n+2n(n-1)P_n. $$

At the same multiset of gaps the worst loss can depend on their order. The layouts $(3,3,1,1)/8$ and $(3,1,3,1)/8$ differ by a factor of three in their maximum adjacent product.

## A recurring bad pair

In the [logarithmic schedule](stop-slack.md) the two largest gaps at an even stage $n$ have labels $n,n+1$. They are siblings. No later split has separated them, so $n^2P_n$ tends along even stages to $1/\log^2 2=2C$. The product of the two largest gaps is also an upper bound at every odd stage.

An alternative schedule could try to avoid having two long siblings alive simultaneously near the head of the queue. The challenge is to account for the extra walking distance this strategy generates elsewhere.

## Further reading

[Inserting Points Uniformly at Every Instance](https://www.jaist.ac.jp/~t-asano/papers/teramoto.pdf) considers sequential insertion on an interval.

[Greedy vector quantization](https://arxiv.org/abs/1409.0732) studies the error of growing finite codebooks.

[Lean statements and supporting proofs](../Stops/Closure.lean) · [Reproduce the experiments](../experiments/stops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
