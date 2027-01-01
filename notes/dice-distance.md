# How close can two fair dice stay?

**EE-056 · Probability couplings**

> **Two dependent dice each show a uniform value in {0,…,n−1}, and their sum is uniform on {0,…,2n−2}. Let d ≥ 1 be an integer. Whenever 2 ≤ n ≤ 2d(d−1)+2, can the joint law be chosen so that the two values differ by at most d on every outcome?**

## The middle of the table

Write $X,Y$ for the two dice, $S=X+Y$ and $m=(n-1)/2$. The identity

$$ |X-m|+|Y-m|-|S-2m|=(|X-Y|-|S-2m|)_+ $$

follows from $|u|+|v|=\max(|u+v|,|u-v|)$. The three uniform laws determine the expected left side. Summing distances to the middle and multiplying the expectation by $2n-1$ gives

$$ \begin{cases} n/2 & n\text{ even},\\ (n-1)^2/(2n)& n\text{ odd}. \end{cases} $$

Condition on $S=s$. Since $X-Y$ and $s$ have the same parity, the largest allowed absolute difference is at most $d_s$, the largest integer at most $d$ of parity $s$. The scaled expectation is therefore at most the sum of $(d_s-|s-(n-1)|)_+$ over all integers $s$, extending by nonnegative terms. Adding the two arithmetic progressions of alternate parities gives $d(d-1)+1$ when $n$ is even and $d(d-1)$ when $n$ is odd. Either case gives $n\le 2d(d-1)+2$.

For comparison, the identity $(X-Y)^2=2X^2+2Y^2-S^2$ gives only $\mathbb E[(X-Y)^2]=(n-1)/3$.

## A feasible table without a distance bound

Choose a uniform real $p$ in $[0,1]$. Conditional on $p$, take two independent binomial counts from $n-1$ trials apiece. The probability of a specified count $i$ in $k$ trials, averaged over $p$, is $1/(k+1)$ by integration of the binomial mass. This works for each die and for the combined $2n-2$ trials.

## Verification

The experiment includes seven symmetric tables found by linear programming. Only the nonzero-width band needs to be stored. Their integer rescalings verify every marginal, every sum and the distance bound exactly. These examples at the seven endpoints alone do not establish all intervening sizes. Lean uses weights whose row and column sums are $2n-1$ and whose antidiagonal sums are $n$. It checks the key absolute-value identity and the two-face table.

## Further reading

[Computational Optimal Transport](https://optimaltransport.github.io/pdf/ComputationalOT.pdf) develops the transport table viewpoint. Here the distribution of the sum is fixed as an additional family of linear constraints.

[Lean statements and supporting proofs](../Couplings/Radius.lean) · [Reproduce the experiments](../experiments/couplings.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
