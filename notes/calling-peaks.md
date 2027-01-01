# Call the peak

**EE-035 · Optimal stopping**

> **A shuffled walk has n up-steps and n down-steps. Watch it unfold and call at most k times, possibly at the start or end. You win if a call lands at the global maximum, with ties allowed. Let K(n) be the least k giving success probability at least one half under optimal play. Does K(n)/√n converge? Is it eventually below 0.45?**

## Why the square root appears

Spend the calls on first visits to levels $0,\ldots,k-1$. By reflecting after a first hit of $k$, the losing probability for $1\le k\le n$ is $\binom{2n}{n-k}/\binom{2n}n$. Its product formula gives at most $\exp(-k^2/(2n))$, enough for the upper estimate.

For the other direction, each fixed time has probability $1/(n+1)$ of being a global maximum. Rotate the steps to start at that time and count nonpositive bridges. The final $\lfloor n/4\rfloor$ times therefore contribute at most $1/4$ by a union bound.

Earlier, a call can only succeed at a running record. With $a$ ups and $b$ downs left, its height is $b-a$, and the conditional chance it is a final maximum is $(b-a+1)/(b+1)$ by reflection. Here $b\ge n/8$. For any chosen call the probability of an early success is thus at most $8\,\mathbb E(M+1)/n$, where $M$ is the final maximum. The same exponential tail above gives $\mathbb E M=O(\sqrt n)$ by summing over levels. A union bound over the calls proves the lower estimate.

## Counting successful continuations

At a running record with no surviving call, let $V(a,b,k)$ count the successful suffixes under optimal play. Write $C_j$ for the Catalan numbers. A call now wins on all suffixes staying weakly below this height. Otherwise restart at the first step strictly above, reached after a nonpositive bridge of length $2j$ and an up-step. This gives

$$
\binom{a+b}a-\binom{a+b}{a-1}+\sum_{j=0}^{a-1} C_j V(a-j-1,b-j,k-1).
$$

Waiting reaches the next weak record by an immediate up-step or a first return after an excursion below the current height. This gives

$$
V(a-1,b,k)+\sum_{j=1}^a C_{j-1} V(a-j,b-j,k).
$$

Use the larger count. A call below a record, or a second call at a level already covered, never helps. Lean defines the target through this recurrence and checks the base cases, a small threshold and a ballot identity. The script separately implements the full stepwise game at small sizes.

## Further reading

[How to stop near the top in a random walk?](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1682-05.pdf) discusses stopping near a walk maximum. The present walk has fixed final height and the number of exact calls may grow.

[Lean statements and supporting proofs](../Bridges/Stop.lean) · [Reproduce the experiments](../experiments/bridges.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
