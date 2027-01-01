# The easiest targets

**EE-076 · Optimal stopping**

> **The n distinct ranks 0 to n−1 arrive in uniformly random order. You know n and see only relative ranks so far. At each arrival, accept it and stop or reject it forever. You must take the last if still waiting. You win if the final rank you accept belongs to a known nonempty set S. Among sets of any fixed size, must every S maximizing the optimal win probability consist of consecutive ranks?**

## A tie away from the edge

The target sets $\{0,1,2,3\}$, $\{1,2,3,4\}$ and $\{2,3,4,5\}$ give the same optimal probability at $n=6$. Each allows 688 wins in 720 orders. There are 15 choices of four ranks. All other choices give fewer wins.

## Computing the optimum

At time $t$ let $j$ be the number of earlier arrivals better than the current one. It is uniform on $0,\ldots,t-1$ independently of earlier relative ranks. Indeed a permutation is encoded uniquely by its successive insertion positions.

Given the order seen so far, the set of absolute ranks in the first $t$ places is a uniform $t$-subset. So for target set $S$, accepting has conditional value

$$ p(t,j)=\frac{\sum_{k\in S}\binom{k}{j}\binom{n-1-k}{t-1-j}}{\binom{n}{t}}. $$

Here the smallest number is best. Compute backward with $V_{n+1}=0$ and

$$ V_t=\frac1t\sum_{j=0}^{t-1}\max\{p(t,j),V_{t+1}\}. $$

This also gives the right value at the compulsory last arrival, because all rewards are nonnegative. The Lean code indexes the same recurrence by the number of arrivals remaining.

## Why the equality cases matter

One backward update of the conditional rewards has the form

$$ p(t-1,j)=\frac{(t-1-j)p(t,j)+(j+1)p(t,j+1)}{t}. $$

To see it, insert the next item above or below the item of interest in the ordered sample. For a fixed earlier position either that position or its right neighbor will be used. Adjacent high values can reinforce each other. But a changed reward below the continuation value need never affect the result. This makes the maximizers of the final probability more subtle than the maximizers of an individual reward.

## Further reading

[On an optimal stopping problem of Gusein-Zade](https://www.sciencedirect.com/science/article/pii/0304414980900137) studies the top-k target. We allow arbitrary sets of equal size and ask about ties for the maximum.

[Lean statements and supporting proofs](../Stopping/Edges.lean) · [Reproduce the experiments](../experiments/stopping.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
