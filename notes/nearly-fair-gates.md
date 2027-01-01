# Nearly fair and easily changed

**EE-130 · Boolean function analysis**

> **Form a binary series and parallel circuit with n independent switches, each used once and closing with probability p. For arbitrarily large n can its success probability F satisfy F(1/2) = 1/2 − 2^(−n) and F′(1/2) ≥ n^(1/4)?**

## A direct construction

Write $p$ for the common closing probability. A leaf passes with probability $p$. If disjoint child circuits pass with probabilities $a,b$, series gives $ab$ and parallel gives $1-(1-a)(1-b)$. Every appearance of a leaf represents a fresh independent switch.

Put one switch in series with $n-1$ parallel switches. For $n\ge 2$ the response $p(1-(1-p)^{n-1})$ has the prescribed value at a half, but its slope there is just $1+(n-2)/2^{n-1}$.

## Optimize two integers at a time

For a circuit on $i$ switches store $a=2^i F(1/2)$ and $r=2^{i-1}F'(1/2)$. With $(b,s)$ denoting the corresponding values for the other child, a series gate gives

$$ (ab,\ br+as). $$

The dual network has response $1-F(1-p)$ so it complements $a$ in $2^i$ and leaves $r$ unchanged. This accounts for parallel gates as well. Keeping only the greatest $r$ at each numerator is exact because both multipliers in the slope formula are nonnegative.

The experiment checks the fourth-power inequality with integer arithmetic. Lean defines the derivative by the product rule and proves the two identities for the dual network.

## Further reading

[The Synthesis and Analysis of Stochastic Switching Circuits](https://arxiv.org/abs/1209.0715) studies how to realize prescribed probabilities with independent switches.

[Lean statements and supporting proofs](../Gates/Slope.lean) · [Reproduce the experiments](../experiments/gates.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
