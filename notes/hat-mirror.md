# No agreement on clockwise

**EE-438 · Distributed games**

> **Binary hats form a ring of any size at least 2r+1. Each player sees r neighbors on each side in order and uses the same deterministic rule to guess their own hat simultaneously. If a fraction a/b can be guaranteed with radius r ≥ 1, can the same fraction be guaranteed at radius r+1 by a rule unchanged when the whole view is reversed, for all ring sizes at least 2(r+1)+1?**

## Two people may turn their heads differently

If a player swaps left and right, the entire word presented to the rule reverses. With a common orientation the rule may use asymmetric comparisons. Without one it must agree on reversed pairs.

For $r=2$ there are four palindromes and six other pairs of views, hence $2^{10}$ symmetric tables. Each has a ring on which every guess is wrong.

## The first recovery

For $r=3$, `0x9ec103f01fc0c378` in the [table convention](hat-fraction.md) is unchanged by reflection. Checking all 64 views and testing cycle weights gives a guarantee of one quarter. That matches the unrestricted optimum one radius earlier. Does this persist for large neighborhoods?

## Further reading

[The hat guessing number of graphs](https://arxiv.org/abs/1812.09752) studies the simultaneous hat game on graphs. Here one rule must work at every position and size.

[Lean statements and supporting proofs](../Hats/Mirror.lean) · [Reproduce the experiments](../experiments/hats.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
