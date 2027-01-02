# A grid with two middle points

**EE-473 · Projection constants**

> **On nodes 0,…,n a real matrix must send every data vector to samples of a polynomial of degree at most two and fix every such sample vector. Write L(n) for the smallest possible maximum absolute row sum (sum of absolute entries). Is L(n) strictly larger than both L(n−1) and L(n+1) for every odd n ≥ 3?**

## Which norm?

With independent input errors allowed anywhere in $[-1,1]$, the worst possible output error is the largest absolute row sum. At $n=3$ an optimal matrix has rows

```text
 19   3  -3   1
  3  11   9  -3
 -3   9  11   3
  1  -3   3  19
```

divided by 20. Its norm is $13/10$. The next values are $11/9$, $217/177$, $703/582$ and $2110/1713$. At $n=2$ the identity is forced.

## How the script certifies a minimum

Let $X$ have columns $1,i,i^2$. Any admissible matrix is $A=XY$ with $YX=I$. The script checks the proposed matrix using zero third differences down columns and $AX=X$. It also supplies a second matrix $B$ satisfying

$$\sum_i\max_j |B_{ij}|=1,\qquad X^T B=M X^T$$

for some $M$. The second condition is checked by zero third differences along the rows of $X^TB$. The entrywise pairing of $B$ with **every** admissible $A$ equals the trace of $M$, by cycling factors in the trace. It cannot exceed the norm of $A$. Equality at the supplied matrix certifies optimality with integer arithmetic.

## Further reading

[Determining Projection Constants of Univariate Polynomial Spaces](https://arxiv.org/abs/1801.04205) studies polynomial projection constants on an interval through optimization. Here the domain and output norms are on finite sets.

[Lean statements and supporting proofs](../Projections/Parity.lean) · [Reproduce the experiments](../experiments/projections.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
