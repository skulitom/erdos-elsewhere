# Help in every short arc

**EE-439 · Symbolic dynamics**

> **Binary hats form a ring of any size at least 2r+1. Each player sees r neighbors on each side in order and uses the same deterministic rule to guess their own hat simultaneously. For every k ≥ 1 is there a radius r ≥ k and a rule guaranteeing at least k correct guesses in every arc of 2k+1 consecutive players, on every coloring?**

## A certificate for three players

A radius-four rule evaluates three consecutive guesses from eleven consecutive hats. Testing each possible eleven-bit input includes every arc on a large ring and even covers shorter rings by periodic repetition.

In the [least-significant-bit table convention](hat-fraction.md) one successful table is

```text
0xcfb438c3f00f0fe040bfff00fc0c01c2cfff380000051de200ffff0ff00c050e
```

## A finite problem at each proposed radius

Use one Boolean variable per possible view. A word of length $2r+2k+1$ determines $2k+1$ tests of variables against specified bits. At least $k$ must succeed. Repeated views may produce the same test, or tests demanding opposite answers. Is there always some finite radius at which all these constraints fit together?

## Further reading

[The hat guessing number of graphs](https://arxiv.org/abs/1812.09752) studies the simultaneous hat game on graphs. Here one rule must work at every position and size.

[Lean statements and supporting proofs](../Hats/Windows.lean) · [Reproduce the experiments](../experiments/hats.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
