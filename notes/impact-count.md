# One push and a triangular count

**EE-357 · Elastic collisions**

> **At 0,…,n−1 place point masses of 1 or 3 on a line. Only the leftmost moves initially, rightward at speed one. Use perfectly elastic impacts. Consider runs that finish with nondecreasing velocities without any triple contact, counting simultaneous disjoint impacts separately. For n ≥ 8, is the greatest possible number of collisions exactly n(n−1)/2?**

## A late exception

The mass word 313 gives the sequence of adjacent-pair indices $0,1,0,1$ starting at zero. It already beats $\binom32$. At five particles 31133 gives 11, and at seven 3131133 gives 23. The exhaustive maxima at sizes eight through fifteen are

$$ 28,\ 36,\ 45,\ 55,\ 66,\ 78,\ 91,\ 105. $$

In each of these cases a 3 followed by all 1s attains the maximum. That family also has a long [settling time](impact-finish.md).

## Exact events

Between impacts write each position as $x+tv$ in absolute time. For adjacent lines with $v_L>v_R$, take the least crossing time $(x_R-x_L)/(v_L-v_R)$. A disjoint tie can be processed from the left. A triple contact discards the run.

For unequal masses $a,b$, the new left velocity is $u-b(u-v)/2$ and the new right velocity is $v+a(u-v)/2$. The same linear transformation applies to the intercepts, since the two positions agree at the impact. Equal masses simply exchange lines. Lean doubles the common denominator at each step, so event comparisons use only integer arithmetic.

## Further reading

[Proof of Murphy-Cohen Conjecture on One-dimensional Hard Ball Systems](https://arxiv.org/abs/math/0601206) treats collision counts under conditions on the ordered masses.

[Lean statements and supporting proofs](../Impacts/Count.lean) · [Reproduce the experiments](../experiments/impacts.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
