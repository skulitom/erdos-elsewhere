# Which sites hurt most?

**EE-179 · Robust quadrature**

> **On the n+1 equally spaced sites of [−1,1] suppose we can lose the t leftmost sites and still choose nonnegative weights integrating the uniform probability measure exactly through polynomial degree d. Can we tolerate any t missing sites, choosing fresh weights after seeing the losses?**

## Surviving an outage

On the grid $x_i=2i/n-1$, $0\le i\le n$, we may choose any nonnegative weights $w_i$. Exactness for the uniform probability distribution on $[-1,1]$ means

$$\sum_i w_i x_i^k=\begin{cases}1/(k+1)&k\text{ even},\\0&k\text{ odd}\end{cases}$$

for every $k$ from 0 through the target degree. In particular the weights sum to one. An unused site has weight zero.

Here the missing sites must receive zero. The proposed test removes sites $0,\ldots,t-1$. A contiguous loss at the edge shortens the available interval, but losing interior sites can create large gaps.

For a quadratic rule, let $u$ be the smallest available site. Since $(x-u)(1-x)\ge0$ on the remaining sites, exactness implies $-1/3-u\ge0$. Losing the leftmost $t$ sites therefore requires $2t/n-1\le-1/3$, or $n\ge3t$. At equality the entire mass has to lie at the two surviving extremes $-1/3$ and 1, with weights $3/4$ and $1/4$.

For cubics, try five intervals. After losing the left endpoint, put weights $11,1,1,11$ divided by 24 at $-3/5,-1/5,1/5,3/5$. This also survives losing the right endpoint instead. To check interior losses the experiment solves the small moment equations again, using exact rational numbers for every deletion pattern.

## Further reading

[Characterization of Positive Quadrature Formulas](https://epubs.siam.org/doi/abs/10.1137/0512079) studies positivity and exactness in quadrature formulas. Here the available sites are prescribed.

[Lean statements and supporting proofs](../Quadrature/Missing.lean) · [Reproduce the experiments](../experiments/quadrature.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
