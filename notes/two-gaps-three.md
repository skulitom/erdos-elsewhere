# One mark can move

**EE-144 · Online geometry**

> **Start with two positive gaps on a circle of circumference one. At each step replace two consecutive gaps by three positive gaps of the same combined length. Must the upper limit of n times the sum of squares at n gaps be at least 1/(6 log²(3/2)), with natural logarithms?**

## A rotating queue

At stage $n$ put the following lengths in cyclic order, starting with index $2n$.

$$ b_j=\frac{\log(1+1/j)}{\log(3/2)},\qquad 2n\le j<3n. $$

Their sum is one. Remove the first two lengths and replace them in place with $b_{3n},b_{3n+1},b_{3n+2}$. Both the removed pair and the inserted triple sum to $\log((n+1)/n)/\log(3/2)$. Reading from the next surviving length gives the next queue. At the initial two-gap step there are no surviving lengths, so start at the first inserted one.

Passing to a Riemann integral gives the limit $\int_2^3 dt/(t\log(3/2))^2=1/(6\log^2(3/2))$.

## The cost of smoothing

With a fixed total $s$ the smallest possible new squared cost on the rebuilt portion is $s^2/3$. The old pair has cost $s^2/2$ plus half the squared difference of its lengths. This makes a highly unequal pair tempting to rebuild immediately. Any lower bound needs to account for how those unequal gaps arose.

The Lean definition permits a cyclic change of starting position both before and after the replacement.

## Further reading

[Efficient Approximations for the Online Dispersion Problem](https://arxiv.org/abs/1704.06823) studies incremental point placement with a separation objective.

[Lean statements and supporting proofs](../Drops/Rolling.lean) · [Reproduce the experiments](../experiments/drops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
