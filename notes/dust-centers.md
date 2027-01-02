# Paying to stay on the dust

**EE-415 · Constrained approximation**

> **A number has independent fair ternary digits 0 or 2 after the point. Divide its law into n consecutive equal masses. Compare the least mean squared error using one representative per bin from the middle-thirds Cantor set with the error using unrestricted bin means. Is 17/9 the sharp uniform upper bound on their ratio over all n ≥ 1?**

## A cheap way to project

For a bin with mean $c$, changing the representative to $y$ adds exactly $(y-c)^2$ to the conditional cost. If $c$ falls in a deleted interval, choose the nearer endpoint. The assigned point is allowed to be anywhere in the Cantor set.

At one bin the mean is $1/2$ and the nearest available point is $1/3$ or $2/3$. Adding $1/36$ to $1/8$ gives a ratio of $11/9$.

## Why this fraction?

For an isolated jump of height $h$ splitting a bin in proportions $u,1-u$, using a nearer endpoint gives conditional error $h^2\min(u,1-u)$. Summing these idealized costs over odd residues gives $1/18+\sum_{j\ge2}(2/9)^j/8=4/63$. Divide by the [unrestricted diagonal contribution](dust-corners.md) $4/119$.

This suggests the ratio along large odd counts. A uniform upper bound would have to account for several jumps sharing one bin. Even counts can be reduced by separating the two top branches.

## Further reading

[Best finite constrained approximations of one-dimensional probabilities](https://www.sciencedirect.com/science/article/pii/S0021904519300280) treats one-dimensional approximation with constraints on weights or locations.

[Least upper bound of the exact formula for optimal quantization of some uniform Cantor distributions](https://arxiv.org/abs/1606.04134) gives background on Cantor quantization with free cell masses.

[Lean statements and supporting proofs](../Dust/Centers.lean) · [Reproduce the experiments](../experiments/dust.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
