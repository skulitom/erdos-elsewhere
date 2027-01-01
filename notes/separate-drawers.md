# Split the box office

**EE-127 · Discrepancy theory**

> **A queue with equal numbers of bills 1, 2 and 3 can buy unit tickets from one empty till with immediate exact change. Divide it into successive groups of k customers, all of size k. Can we send one customer of each group to each of k separate cashiers, in group order, if every drawer starts with two ones?**

## Why one fails

In the groups `11 23 23`, each cashier has two singles after the first round if both started with one. The cashier receiving the first three spends both singles. That drawer cannot serve either customer in the last group. The original sequential queue works with zero reserve.

## Why three suffice

In every prefix of the original queue, the bill counts satisfy $A\ge B\ge C$. The first inequality pays for all the twos. Equality of the three final totals means there cannot be any spare singles to pay a three, so each three must find a two.

Make a bipartite multigraph. On one side put the given groups, and on the other put successive packets of $k$ occurrences of each bill value, allowing a short last packet per value. Each customer gives an edge. Properly edge-color with $k$ colors, one per cashier. To see why, add dummy vertices until both sides have the same size, then pair degree deficits across the two sides until every vertex has degree $k$. Each set of left vertices sends $k$ edges per vertex into neighbors of capacity $k$, so Hall’s condition holds. Remove a perfect matching and repeat to get the colors.

At every group boundary a cashier receives either the floor or the ceiling of one $k$th of each cumulative count. Thus in its own sequence neither $B-A$ nor $C-B$ exceeds one. The reserve formula then gives three. Getting down to two requires coordinating the times when these bounds are tight.

## A test using two prefixes

Let $A,B,C$ count bills of values one, two and three in a prefix. Put $S=B-A$ and $T=C-B$. A two needs one unit of change. A three should take a two whenever available, since two singles can always substitute for a two later.

By time $j$ the number of threes that have had to take two singles is the running maximum of $T(i)$ for $0\le i\le j$. This follows by matching each three to an earlier unused two whenever possible. Include the empty prefix so this maximum is nonnegative. The necessary and sufficient starting reserve is therefore

$$ R=\max_{0\le i\le j\le |w|} \big(S(j)+2T(i)\big). $$

In Lean the bills have codes zero, one and two in increasing order of value.

## Further reading

[Always Able to Give Change](https://beyondstep.keithmcnulty.org/ch09/ballot.html) presents a two-denomination version of the queue problem.

[Lean statements and supporting proofs](../Tickets/Drawers.lean) · [Reproduce the experiments](../experiments/tickets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
