# One more sample point

**EE-554 · Polynomial interpolation**

> **Among k distinct integers in 0,…,n let x₁ < ⋯ < xₖ maximize the product of all pairwise distances. Independently choose any maximizing set y₁ < ⋯ < yₖ₊₁ for k+1 points on the same grid. For 2 ≤ k ≤ n must yᵢ ≤ xᵢ ≤ yᵢ₊₁ hold at every rank i?**

## Touching is allowed

On $0,\ldots,10$ the optimal six-point sets are

$$\{0,1,3,6,9,10\},\qquad\{0,1,4,7,9,10\}.$$

The optimal seven-point set is $\{0,1,3,5,7,9,10\}$. Whichever six-point design is chosen, at least one internal node coincides even after ignoring 1 and 9.

## A possible exchange

Pool the two designs, keeping both copies of any shared site. Give the odd positions in the sorted pool to the larger design and the even positions to the smaller. This produces the desired order. Can one show that the product of the two Vandermonde determinants increases strictly whenever the original order violates an inequality?

The midpoint trick from [EE-553](fekete-ties.md) compares vectors of **equal** lengths. Here an exchange needs to accommodate an extra point and all of its distances.

## Further reading

[Geometric Weakly Admissible Meshes, Discrete Least Squares Approximations and Approximate Fekete Points](https://arxiv.org/abs/0902.0215) studies the selection of interpolation nodes from finite grids. The question compares successive sample sizes.

[Lean statements and supporting proofs](../Fekete/Weave.lean) · [Reproduce the experiments](../experiments/fekete.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
