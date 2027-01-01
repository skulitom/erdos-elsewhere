# Too much length in the long gaps

**EE-141 · Approximation theory**

> **Starting with the unit interval, split one gap at an interior point at each step. With n gaps let Dₙ be the sum of all positive excesses of their lengths over 1/n. Must limsup Dₙ be at least 1 − (1 + log log 2)/log 2, using natural logarithms?**

## A narrow interval

For $n<m<2n$, at least $2n-m$ of the old gaps are still untouched at stage $m$. Each such length $x$ contributes at least $1/n-1/m$ to the sum of its earlier deficit and later excess. Total deficit equals total excess at each stage. Thus

$$ D_n+D_m\ge (2n-m)(1/n-1/m). $$

Choosing $m$ near $\sqrt 2\,n$ gives a lower bound of $(3-2\sqrt 2)/2$ for the upper limit. To close the remaining gap one might count survivors across more than two stages.

## A logarithmic schedule

For $j\ge1$ write $b_j=\log(1+1/j)/\log 2$. At stage $n$ use the lengths $b_n,\ldots,b_{2n-1}$. They sum to one by telescoping. Replacing $b_n$ by $b_{2n}$ and $b_{2n+1}$ gives the next multiset because the two new lengths sum to the old one. Place the children where the parent lay. The indices label sizes independently of their spatial order.

As $j/n$ runs from one to two, $n b_j$ approaches $1/((j/n)\log 2)$ uniformly. The limiting sum is a Riemann integral,

$$ \int_1^{1/\log 2}\left(\frac1{t\log 2}-1\right)\,dt
   =1-\frac{1+\log\log 2}{\log 2}. $$

Lean proves the individual deficit inequality and the equality of the two totals after subtracting the mean.

## Further reading

[Efficient Approximations for the Online Dispersion Problem](https://arxiv.org/abs/1704.06823) studies incremental point placement with a separation objective.

[Lean statements and supporting proofs](../Drops/Excess.lean) · [Reproduce the experiments](../experiments/drops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
