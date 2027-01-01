# Mix from one end

**EE-145 · Spectral optimization**

> **Place n real numbers of sum zero on a path. Average the endpoints of every edge exactly once, in a chosen order. Does going from left to right minimize the worst ratio of final to initial sums of squares over nonzero inputs?**

## The order matters even for three edges

Number the edges of a four-vertex path $0,1,2$. In the order $0,2,1$ the input $(1,1,-1,-1)$ becomes $(1,0,0,-1)$. It retains half its energy. Under $0,1,2$ it becomes $(1,0,-1/2,-1/2)$, retaining only $3/8$. The worst input for this latter order is different.

Write $M$ for the matrix of the sweep after subtracting the matrix with every entry $1/n$. This removes the constant direction. The worst ratio is the largest eigenvalue of $M^\mathsf{T}M$. For four vertices the straight sweep gives $(9+\sqrt{17})/32$.

## Reducing the search

Disjoint edges commute. Record, for each pair of adjacent edges, which comes first. Any two orders giving the same comparisons can be related by swaps of commuting neighbors. To see this, move the first edge of one order to the front of the other. Everything it passes must be disjoint from it. Repeat on the remaining list.

Thus only $2^{n-2}$ orders need to be examined. The experiment uses power iteration to estimate the maximum. Lean expresses the comparison by matching every unit-energy input for the straight order with a unit-energy input for the competing order.

## Further reading

[Paving the Way for Consensus](https://arxiv.org/abs/2110.14609) studies convergence of averaging protocols on graphs.

[Lean statements and supporting proofs](../Sweeps/Worst.lean) · [Reproduce the experiments](../experiments/sweeps.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
