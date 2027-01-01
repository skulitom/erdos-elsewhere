# The odds of exact balance

**EE-271 · Local limit theory**

> **Deal labels 1 through 3n to three fair n-sided dice A, B, C with consecutive labels always on different dice. Call a deal balanced if the numbers of winning face pairs for A over B, B over C and C over A are all equal to a common W. Higher label wins. If P(n) is the probability of balance under a uniformly random legal deal, does n³P(n) tend to 2√3/π?**

## A change of coordinates

Let $x,y,z$ count wins for AB, BC and CA, and let $S_A$ denote the sum of A's labels. Smaller labels on A itself contribute $1+\cdots+n$ to its ranks. Smaller labels on B contribute $x$, and those on C contribute $n^2-z$. Thus

$$S_A=n(3n+1)/2+x-z.$$

Rotating letters gives two more equations. Equal sums are equivalent to equal win counts. This lets the experiment join two half-words by their counts and position sums.

## A local Gaussian guess

Before conditioning on equal counts, choose the next letter uniformly among the other two. A centered one-letter indicator has lag-one correlation $-1/2$ and correlations $(-1/2)^j$ at lag $j$. Their two-sided sum is $1/3$. Applying that factor to the usual fixed-count covariance suggests the matrix

$$n^3\begin{pmatrix}1/6&-1/12\\-1/12&1/6\end{pmatrix}$$

for the sums of A and B. Its Gaussian density at the center is $2\sqrt3/(\pi n^3)$. Justifying the approximation at a single lattice point after conditioning is the key difficulty.

## Further reading

[Balanced Non-Transitive Dice](https://arxiv.org/abs/1602.00969) studies the balance condition without the consecutive-label restriction.

[Lean statements and supporting proofs](../Deals/Chance.lean) · [Reproduce the experiments](../experiments/deals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
