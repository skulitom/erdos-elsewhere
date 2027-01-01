# The area of a balanced deal

**EE-272 · Probability and geometry**

> **Deal labels 1 through 3n to three fair n-sided dice A, B, C with consecutive labels always on different dice. Call a deal balanced if the numbers of winning face pairs for A over B, B over C and C over A are all equal to a common W. Higher label wins. Among balanced legal deals chosen uniformly, does the mean of (2W−n²)²/n² tend to 1/135?**

## Three directed steps

Use $A=(1,0)$, $B=(0,1)$ and $C=(-1,-1)$. The word closes. Summing determinants over earlier and later steps gives twice its signed area. Each of the three cyclic contests contributes $n^2-2W$, so the area equals $3(n^2-2W)/2$. Equal position sums also force the sum of all partial positions to vanish.

## Where the small constant comes from

After dividing coordinates by $\sqrt n$, a possible limiting model is a planar Brownian bridge conditioned to have time average zero. The covariance matrix for its two step coordinates before pinning is suggested by the correlation calculation in [EE-271](balance-by-chance.md). With the present step vectors it is

$$\tfrac13\begin{pmatrix}2&1\\1&2\end{pmatrix}.$$

For a unit coordinate the proposed pinned kernel is $K(s,t)=\min(s,t)-st-3s(1-s)t(1-t)$. Formally integrating $K$ against its mixed derivative gives $1/15-1/60=1/20$ for the area variance with independent unit coordinates. Multiply by the spatial determinant $1/3$ and by $4/9$ to convert area to margin. This motivates the target. The finite computation neither proves convergence to this process nor controls its tails.

## Further reading

[Balanced Non-Transitive Dice](https://arxiv.org/abs/1602.00969) studies the balance condition without the consecutive-label restriction.

[Lean statements and supporting proofs](../Deals/Area.lean) · [Reproduce the experiments](../experiments/deals.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
