# A deadline that reverses the ranking

**EE-557 · Stochastic orders**

> **On an n-site ring of zeros and ones, n ≥ 3, a uniform site copies a uniform neighbor at each step, with fresh choices. Let T be the first time of agreement. For every integer t ≥ 0, among starts with k ones, is E[max(T−t,0)] minimized by the word with bit i equal to floor((i+1)k/n)−floor(ik/n) for i = 0,…,n−1?**

## Eight steps give the wrong prediction for the mean

Use the two starts `0010100101` and `0010010101`. The first is the evenly spaced word up to rotation. Among $20^8$ possible update lists, it has 28,672 **more** unfinished lists than the second. That disadvantage persists at step fifteen, and reverses at sixteen.

The mean times to agreement, obtained by solving the first-step equations, are about $100.853$ and $101.276$ respectively. The first pattern wins at deadline zero under the proposed comparison.

## Integrate the tail

Write $P$ for the one-step averaging operator and $u$ for the mean time function. Agreement is absorbing, so

$$\mathbb E_v[(T-t)_+]=(P^t u)(v).$$

This weights the whole tail beyond $t$. It differs from conditioning on still being in disagreement. Lean uses the equations $u=0$ on constant words and $u=1+Pu$ elsewhere. The solution is unique since from every state some fixed-length sequence of updates can spread one opinion to everyone.

The experiment solves for $u$ by grouping states according to the number of disagreeing edges. Copying can remove two such edges or preserve their count. It can never add any.

## Further reading

[Coalescing random walks and the voter model](https://www.stat.berkeley.edu/~aldous/RWG/Book_Ralph/Ch14.S3.html) describes the voter process and its backward interpretation. We count individual updates, including copies that change nothing.

[Lean statements and supporting proofs](../Copying/Residual.lean) · [Reproduce the experiments](../experiments/copying.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
