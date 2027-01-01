# Pay by distance

**EE-094 · Geometric networks**

> **Seat N = 2^d people at positions 0 through N−1 on a line. Each knows a different fact. Each round pairs everyone for calls, each pair exchanging all known facts. If everyone knows everything after d rounds, is the sum of all call lengths at least N(N−1)/2, where a call costs the distance between its endpoints?**

## A construction at every size

In round $j$, starting at zero, pair each label with the label obtained by toggling binary digit $j$. Every call that round spans $2^j$ places. Any fact can reach any destination by crossing on exactly the digits in which the two labels differ. Total cost is

$$ \frac N2(1+2+\cdots+2^{d-1})=\frac{N(N-1)}2. $$

## Counting all routes

Each ordered source and destination has a unique route, since the number of binary sequences of stay-or-cross decisions is $2^d$. A call in round $t$, indexed from one, is traversed by exactly $2^{t-1}2^{d-t}$ routes in each direction. Indeed, choose the decisions before and after the crossing. The chosen earlier decisions determine the source by running backward.

Summing the route lengths therefore gives $N$ times the total cost. Direct distances between all ordered pairs sum to $N(N^2-1)/3$. This proves the preliminary lower bound by the triangle inequality.

## How to optimize the seats

For a subset $S$ of people let $c(S)$ count calls across its boundary. Each call contributes its length to the sum of cut sizes along a seating order. Thus the best cost of a chain of initial segments ending in $S$ obeys

$$ D(S)=c(S)+\min_{v\in S}D(S\setminus\{v\}),\qquad D(\varnothing)=0. $$

The script fixes the first pairing by relabeling people, then optimizes all seatings for each successful schedule. Lean counts each call at both ends so the target contains no division.

## Further reading

[Gossiping in Minimal Time](https://epubs.siam.org/doi/10.1137/0221010) discusses minimum-time gossip. Here communication time is fixed and each call has a geometric cost.

[Lean statements and supporting proofs](../Calls/Wire.lean) · [Reproduce the experiments](../experiments/calls.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
