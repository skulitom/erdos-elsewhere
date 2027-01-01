# Where to open the line

**EE-126 · Cyclic orders**

> **Arrange n copies of each bill 1, 2 and 3 around a circle. Customers buy one ticket costing one, in cyclic order, with exact change given immediately. Can the cashier choose a starting customer so that ⌈2n/3⌉ initial ones and no other starting bills suffice?**

## A circular obstruction

Take $1^n3^n2^n$, with exponents indicating repetition. Open inside the twos so that $x$ twos come first. Then $x$ initial singles are needed right away. After the ones have arrived, only $x$ of the threes can receive a two. The other $n-x$ threes must take two singles each. Completing the queue therefore needs exactly

$$ \max\{x,2(n-x)\} $$

initial singles. Its minimum over integral $x$ is $\lceil 2n/3\rceil$. Starting among the ones exposes all threes before any two, and starting among the threes leaves all twos ahead of any one. Neither improves this minimum.

Opening just after a maximum of the cumulative number of threes minus twos gives a simple upper bound of $n$ for every word. Each three then has an earlier two available. The question asks whether spending some of those twos later can compensate for moving the cut.

## A test using two prefixes

Let $A,B,C$ count bills of values one, two and three in a prefix. Put $S=B-A$ and $T=C-B$. A two needs one unit of change. A three should take a two whenever available, since two singles can always substitute for a two later.

By time $j$ the number of threes that have had to take two singles is the running maximum of $T(i)$ for $0\le i\le j$. This follows by matching each three to an earlier unused two whenever possible. Include the empty prefix so this maximum is nonnegative. The necessary and sufficient starting reserve is therefore

$$ R=\max_{0\le i\le j\le |w|} \big(S(j)+2T(i)\big). $$

In Lean the bills have codes zero, one and two in increasing order of value.

## Further reading

[Always Able to Give Change](https://beyondstep.keithmcnulty.org/ch09/ballot.html) presents a two-denomination version of the queue problem.

[Lean statements and supporting proofs](../Tickets/Circle.lean) · [Reproduce the experiments](../experiments/tickets.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
