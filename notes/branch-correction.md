# A logarithm from reversing the generations

**EE-365 · Branching processes**

> **Start with one root. A schedule has m generations of type 2 and m of type 3 in any order. In type k each current vertex independently has k children with probability 1/k and none otherwise. Let R(w) be the reciprocal probability that the final level is nonempty. Does R(2^m 3^m) − R(3^m 2^m) − (log m)/6 equal a constant plus O(log(m+1)/m) as m grows, with natural logarithms and powers meaning repeated generations?**

## Run the schedule backward

If a child has probability $x$ of a surviving line, its parent has probability

$$ f_k(x)=\frac{1-(1-x)^k}{k} $$

of having a surviving line. Thus $23$ gives $f_2(f_3(1))=5/18$, and $32$ gives $7/24$. The difference of reciprocals is $6/35$.

## A correction to linear growth

Write $u=1/x$. One backward step increases $u$ by $1/2+1/(4u)+O(u^{-2})$ for type 2 and $1+2/(3u)+O(u^{-2})$ for type 3. In a long first block of backward steps the harmonic coefficients are therefore $(1/4)/(1/2)=1/2$ and $(2/3)/1=2/3$ respectively. The next block starts at a value of order $m$, leaving only a bounded harmonic sum.

Subtracting suggests the coefficient $1/6$. The proposed estimate asks for convergence of the residual with a rate. The experiment iterates the reciprocal updates at high precision.

## Further reading

[A unifying approach to branching processes in varying environments](https://arxiv.org/abs/1703.01960) studies survival and extinction for time-dependent offspring laws.

[Lean statements and supporting proofs](../Generations/Correction.lean) · [Reproduce the experiments](../experiments/generations.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
