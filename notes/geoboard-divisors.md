# When the square loses

**EE-563 · Lattice geometry and asymptotics**

> **Let P(m,n) be the probability that four distinct uniform points without replacement from an m by n lattice array are all vertices of their convex hull. Write S(n) = ∑ φ(d)/d over positive divisors d of n, with φ Euler’s totient. Does n⁴[P(n−1,n+1)−P(n,n)] + 12S(n) − (36/π²) log n converge to a finite constant, using natural logarithms?**

## A discontinuous second difference

For $d\ge1$, let $L_d(n)$ count ordered pairs of indices in $0,\ldots,n-1$ whose difference is divisible by $d$, including equal indices. With $q=\lfloor(n-1)/d\rfloor$,

$$L_d(n)=n+q(2n-d(q+1)).$$

For $J$ the sum of coordinate-difference gcds over unordered pairs of distinct grid points, the identity $\sum_{d\mid g}\varphi(d)=g$ gives

$$2J(m,n)=\sum_{d<\max(m,n)}\varphi(d)(L_d(m)L_d(n)-mn).$$

In the rectangle-minus-square difference use $r=\lfloor n/d\rfloor$. The contribution inside the sum is $-4r(r+1)$ unless $d$ divides $n$. In that case add $2(nr+2r+1)$. The leading exceptional part in $J$ is $n^2 S(n)$.

## What might remain

The convex count in [EE-561](geoboard-column.md) has a term $-(N-2)T/2$, with $N=mn$ and $T=J-\binom N2$. Dividing by $\binom N4$ and scaling by $n^4$ therefore suggests subtracting a contribution of $-12S(n)$. The other part of the totient sum and the changing denominator suggest the logarithm.

At sides 99,991 and 100,000 the raw scaled changes are about $34.019$ and $-151.983$. After both corrections they are $16.025$ and $16.023$. The experiment also computes the squared gcd sum by replacing the totient with the count of ordered residue pairs jointly coprime to $d$. This supplies a second way to evaluate the box sums.

## Further reading

[OEIS A189413](https://oeis.org/A189413) records the square-grid counts that enter one side of the comparison.

[Pick’s theorem](https://mathworld.wolfram.com/PicksTheorem.html) underlies the reduction to lattice distances.

[Lean statements and supporting proofs](../Geoboards/Bias.lean) · [Reproduce the experiments](../experiments/geoboards.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
