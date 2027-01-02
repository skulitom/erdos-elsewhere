# One setting for every crowd

**EE-463 · Discrepancy theory**

> **From one top bin drop t balls through n rows of pegs. A ball at bin j goes to j or j+1 on the next row. Each peg alternates between those directions. Choose the first direction separately at every peg before learning t. Is there an absolute C such that for every n ≥ 2 some setting keeps the count in every initial segment of the bottom row within C log n of its independent fair-turn expectation for every t ≥ 0?**

## The board is a program

Mark a peg L when it first sends a ball left, R otherwise. At depth three try

```text
  L
 L L
R R R
```

The eight successive landing bins, counting from zero, can be read off from successive prefix totals. Every initial stretch gives all three nontrivial bin counts to within half a ball of the binomial predictions, when counted cumulatively from the left.

## Every stopping time

A block of $2^n$ balls restores every peg, since a vertex in row $r<n$ handles a multiple of $2^{n-r}$ balls. It suffices to check one period. What makes the problem a design question is that the directions determining a short prefix also constrain all its continuations. Compare the linear scale possible under a common initial direction in [EE-462](peg-deficit.md).

## Further reading

[Deterministic Random Walks on the Integers](https://arxiv.org/abs/math/0602300) studies discrepancy for rotors on the line. Here the levels use fresh pegs, with a single source at the top.

[Lean statements and supporting proofs](../Pegs/Program.lean) · [Reproduce the experiments](../experiments/pegs.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
