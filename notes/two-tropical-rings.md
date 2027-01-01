# A race between unequal circuits

**EE-253 · Max-plus dynamics**

> **Start with n scores equal to zero. For a fixed n by n matrix A with entries 0, 1 or 2, replace each score i by max over j of A(i,j) plus the old score j, then subtract the new minimum from every score. Take two disjoint directed cycles of lengths 1 ≤ a < b with n = a+b. Give one edge of each weight 1, the other cycle edges weight 2 and all remaining entries weight 0. Does the score vector first enter its eventual cycle at time a⌈b/(b−a)⌉, with least period b?**

## A zero still permits a jump

Index rows by the starting vertex and columns by the destination. Before normalization the score is the best reward over walks of a given length starting at that row. Subtracting a common constant preserves all future score differences. Both cycle means are below two. The longer cycle loses one unit every $b$ steps, against every $a$ steps for its rival.

## Waiting for the phase to line up

For $(a,b)=(2,3)$ the first vectors are

$$00000,\ 01011,\ 00010,\ 01111,\ 00011.$$

The first return is from time nine to time six. At fixed $a=4$ and $b=5,6,7,8$, the proposed delays are $20,12,12,8$. A jump can be worth its cost at some phases earlier than at others. The formula concerns the first time the entire vector is on its eventual orbit.

## Further reading

[Weak CSR expansions and transience bounds in max-plus algebra](https://arxiv.org/abs/1310.2475) derives transient bounds in the broader theory of max-plus matrix powers.

[Lean statements and supporting proofs](../Tropics/Race.lean) · [Reproduce the experiments](../experiments/tropics.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
