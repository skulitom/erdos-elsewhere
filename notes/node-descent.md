# A shortest improving slide

**EE-356 · Discrete optimization**

> **For d+1 distinct nodes in {0,…,n}, their cost is the sum over nodes x of the reciprocal of the product of distances from x to all other nodes. Assume 1 ≤ d ≤ n and both endpoints are selected. From any nonoptimal choice, is there a one-unit slide of one interior node to a vacant position that strictly reduces both cost and the minimum sum of ranked absolute differences to an optimal choice?**

## What steepest descent misses

Take $n=10,d=4$. The four optimal choices are $(0,a,5,b,10)$ with $a\in\{1,2\}$ and $b\in\{8,9\}$. Scale the [interpolation cost](node-drift.md) by $10!$.

| Three interior nodes | Cost after scaling | Distance to the nearest optimum |
|---|---:|---:|
| 5, 7, 8 | 199584 | 5 |
| 4, 7, 8 | 138600 | 4 |
| 6, 7, 8 | 378000 | 6 |
| 5, 6, 8 | 172368 | 4 |
| 5, 7, 9 | 137088 | 5 |

The last move gives the greatest saving. It merely transfers the last interior node between the two possible optimal locations. The first move toward the left still saves 60984 and shortens the journey.

## From a single step to a whole route

A slide can reduce the minimum distance by at most one. Repeating the proposed step would therefore give a shortest sequence of strictly improving slides. The experiment obtains all optimal rank choices from the alternating signs of a polynomial, then examines every starting set.

## Further reading

[NIST DLMF, Approximation Techniques](https://dlmf.nist.gov/3.11) gives background on minimax approximation and Chebyshev polynomials.

[Lean statements and supporting proofs](../Nodes/Descent.lean) · [Reproduce the experiments](../experiments/nodes.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
