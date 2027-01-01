# Does the cost force the gaps?

**EE-142 · Stability of approximation**

> **Split one gap of the unit interval at each step. Suppose n times the sum of squared lengths at stage n tends to 1/(2(log 2)²). Can the gaps be paired with log(1+1/j)/log 2 for j = n through 2n−1 so that the sum of absolute differences tends to zero?**

## What a second moment leaves undetermined

For $j\ge1$ write $b_j=\log(1+1/j)/\log 2$. At stage $n$ use the lengths $b_n,\ldots,b_{2n-1}$. They sum to one by telescoping. Replacing $b_n$ by $b_{2n}$ and $b_{2n+1}$ gives the next multiset because the two new lengths sum to the old one. Place the children where the parent lay. The indices label sizes independently of their spatial order.

As $j/n$ runs from one to two, $n b_j$ approaches $1/((j/n)\log 2)$ uniformly. Thus the normalized sum of squares tends to

$$ \int_1^2 \frac{dt}{t^2(\log 2)^2}=\frac1{2(\log 2)^2}. $$

At one stage, knowing the first two moments gives very little information about the sorted lengths. For example, two equal populations at normalized sizes $1\pm\sqrt{1/(2(\log 2)^2)-1}$ have the same moments as the continuous profile. The hypothesis imposes a limit through every stage of a single refinement.

## The exact drop

Replacing $x+y$ with $x$ and $y$ decreases the raw sum of squares by $2xy$. For fixed parent length this drop is maximized at a midpoint. However, repeatedly bisecting the longest interval can leave a large number of equal gaps all waiting to split. At $n=2^r+j$, with $0\le j\le2^r$, this rule gives normalized cost $(1+t)(1-t/2)$ for $t=j/2^r$.

Lean defines closeness by allowing an arbitrary permutation of the actual lengths and summing absolute errors against the logarithmic list.

## Further reading

[Efficient Approximations for the Online Dispersion Problem](https://arxiv.org/abs/1704.06823) studies incremental point placement with a separation objective.

[Lean statements and supporting proofs](../Drops/Stability.lean) · [Reproduce the experiments](../experiments/drops.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
