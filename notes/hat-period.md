# How long can failure hide?

**EE-440 · Extremal symbolic dynamics**

> **Repeat a nonempty binary word periodically. At every position the same deterministic rule guesses the bit from its r neighbors on each side in order. Among rules for which some periodic word makes every guess wrong, is the largest possible shortest such word length 3·4^(r−1)+1 for every r ≥ 2?**

## Keep just the wrong edges

Use the [directed word graph](hat-fraction.md), but erase every edge that guesses correctly. The desired period is the length of a shortest directed cycle. There are $4^r$ vertices, so a finite shortest period is at most $4^r$.

## Two long cycles

These pairs give the rule in hexadecimal followed by a repeating word. Rotating the word does not change the outcome.

```text
0x9926
1001110110000

0x94b659696a69b2d6
1000110101100111100101001100010111111011101000000
```

At radius two the experiment examines every table. At radius three it runs a breadth-first search from each vertex of the displayed rule. A radius-three upper bound would need an argument over other tables as well.

## Further reading

[The hat guessing number of graphs](https://arxiv.org/abs/1812.09752) studies the simultaneous hat game on graphs. Here one rule must work at every position and size.

[Lean statements and supporting proofs](../Hats/Period.lean) · [Reproduce the experiments](../experiments/hats.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
