# The parity of the float

**EE-125 · Asymptotic enumeration**

> **Shuffle n copies of each bill 1, 2 and 3 uniformly. Each customer buys a ticket costing one and must receive exact change before the next. Let R be the least initial number of ones needed, with no other starting bills. Does √n times (P(R even) − P(R odd)) converge to a finite strictly positive limit?**

## A test using two prefixes

Let $A,B,C$ count bills of values one, two and three in a prefix. Put $S=B-A$ and $T=C-B$. A two needs one unit of change. A three should take a two whenever available, since two singles can always substitute for a two later.

By time $j$ the number of threes that have had to take two singles is the running maximum of $T(i)$ for $0\le i\le j$. This follows by matching each three to an earlier unused two whenever possible. Include the empty prefix so this maximum is nonnegative. The necessary and sufficient starting reserve is therefore

$$ R=\max_{0\le i\le j\le |w|} \big(S(j)+2T(i)\big). $$

In Lean the bills have codes zero, one and two in increasing order of value.

## Track a small effect without simulation

The dynamic program keeps the three counts, the running maximum of $T$ and the highest reserve required so far. Each of the three possible next bills is a single extension, provided that value has not been exhausted. Equal states can be combined, preserving the number of words reaching the state.

| Copies of each | 2 | 4 | 8 | 16 |
| --- | --- | --- | --- | --- |
| Even excess | 0.1111 | 0.1222 | 0.0980 | 0.0747 |
| After multiplying by $\sqrt n$ | 0.1571 | 0.2444 | 0.2771 | 0.2986 |

The maximum involves both unit jumps and double jumps. One route is to pair queues of opposite parity by changing the last step at which a new record is attained, and study the queues left over.

## Further reading

[Always Able to Give Change](https://beyondstep.keithmcnulty.org/ch09/ballot.html) presents a two-denomination version of the queue problem.

[Lean statements and supporting proofs](../Tickets/Reserve.lean) · [Reproduce the experiments](../experiments/tickets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
