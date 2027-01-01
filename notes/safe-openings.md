# How many good first moves?

**EE-047 · Discrete game theory**

> **Around a circle lie 2m+1 tokens, m worth one and the rest worth zero, with m ≥ 1. Alice takes any token. Then Bob and Alice alternate taking one token from either end of the remaining arc until empty. Set t = ⌈4m/9⌉. Are there always at least 2m+3−4t distinct openings from which Alice can guarantee at least t points?**

## A sparse set of good starts

In `1010100` the guaranteed scores in order are $1,1,2,1,1,0,0$. Only the middle prize reaches the threshold of two. In `101010100` the same threshold can be achieved from three positions, one of which pays nothing immediately.

## An exact example for every size

Use the word $(10)^m0$, in the displayed linear order before joining its ends. Let the chosen token have value $x$ and let $a,b$ count the prizes strictly before and strictly after it. The exact guaranteed score is

$$ x+\min(a,b). $$

After the opening, Bob plays first on an even line and can secure either parity class of the line. In the example all earlier prizes belong to one class and all later prizes to the other, since passing through the cut reverses parity. Hence Alice gets at most the stated amount.

For the reverse inequality, whenever Bob takes an end, Alice takes the opposite end. Each round removes the two tokens at equal distances from her opening. The nearest $\min(a,b)$ prizes on each side pair with each other, because the two alternating stretches have their prizes at equal distances. Alice gets one prize from every such pair.

For $t\ge1$ with $2t\le m+1$, this gives $m-2t+2$ good prize positions and $m-2t+1$ good blanks. The sum is the proposed bound. The specified ceiling satisfies this inequality even at $m=1$.

## Verification

Lean evaluates a line as its total weight minus the smaller of the opponent's two continuation values. It checks the seven-token score list and counts starts by position, including moves equivalent under a symmetry. The experiment tests one representative per rotation and also checks the displayed family.

## Further reading

[Solution of Peter Winkler’s Pizza Problem](https://arxiv.org/abs/0812.4322) proves the four-ninths guarantee for arbitrary nonnegative weights. The question here concerns multiplicity of good starts.

[Lean statements and supporting proofs](../Moves/Ring.lean) · [Reproduce the experiments](../experiments/moves.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
